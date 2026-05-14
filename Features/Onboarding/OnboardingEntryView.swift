import SwiftUI
import SwiftData

struct OnboardingEntryView: View {
    let productName: String
    let makeAccountConnectionService: () -> MailAccountConnectionServicing
    @Environment(\.modelContext) private var modelContext
    private let selectionState = OnboardingAccountSelectionState.default
    @State private var form = IMAPConnectionForm.empty
    @State private var portText = "993"
    @State private var selectedProvider: MailProvider?
    @State private var flow: IMAPOnboardingFlow?
    @State private var isSubmittingIMAPConnection = false
    @State private var submissionTask: Task<Void, Never>?

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(productName)
                .font(.largeTitle)
                .fontWeight(.semibold)
                .accessibilityAddTraits(.isHeader)

            Text("Your calm email workspace starts here.")
                .font(.body)
                .foregroundStyle(.secondary)

            AccountTypeSelectionView(
                accountTypes: selectionState.supportedAccountTypes,
                selectedProvider: $selectedProvider,
                isDisabled: isSubmittingIMAPConnection
            )

            if selectedProvider == .imap {
                IMAPConnectionFormView(
                    explanation: imapConnectionExplanation,
                    form: $form,
                    portText: $portText,
                    state: isSubmittingIMAPConnection ? .connecting : flow?.state,
                    message: isSubmittingIMAPConnection ? "Connecting IMAP account..." : (flow?.userFacingMessage ?? ""),
                    isSubmitting: isSubmittingIMAPConnection,
                    onSubmit: submitIMAPConnection
                )
            } else if let selectedProvider {
                ProviderUnavailableView(provider: selectedProvider)
            }
        }
        .padding()
        .frame(maxWidth: 520, alignment: .leading)
        .onDisappear {
            submissionTask?.cancel()
            submissionTask = nil
            isSubmittingIMAPConnection = false
        }
        .task {
            let processor = SwiftDataSecretCleanupScheduler(modelContext: modelContext)
            makeIMAPOnboardingFlow().processPendingSecretCleanup(using: processor)
        }
    }

    private var imapConnectionExplanation: String {
        selectionState.supportedAccountTypes.first { $0.provider == .imap }?.connectionExplanation ?? ""
    }

    private func submitIMAPConnection() {
        guard isSubmittingIMAPConnection == false else {
            return
        }

        isSubmittingIMAPConnection = true
        var submittedForm = form
        let submittedPortText = portText
        let submittedPort = Int(submittedPortText.trimmingCharacters(in: .whitespacesAndNewlines))
        submittedForm.port = submittedPort ?? 0
        let startingFlow = flow ?? makeIMAPOnboardingFlow()

        submissionTask = Task {
            var submittedFlow = startingFlow
            await submittedFlow.submitFromUserInterface(form: submittedForm)
            guard Task.isCancelled == false else {
                return
            }
            flow = submittedFlow
            form = submittedFlow.form
            if submittedPort == nil, case .failed(.validation(let missingFields)) = submittedFlow.state, missingFields.contains(.port) {
                portText = submittedPortText
            } else {
                portText = String(submittedFlow.form.port)
            }
            isSubmittingIMAPConnection = false
            submissionTask = nil
        }
    }

    private func makeIMAPOnboardingFlow() -> IMAPOnboardingFlow {
        IMAPOnboardingFlow(
            accountConnectionService: makeAccountConnectionService(),
            accountRepository: SwiftDataMailAccountRepository(modelContext: modelContext),
            secretStore: KeychainSecureSecretStore(),
            secretCleanupScheduler: SwiftDataSecretCleanupScheduler(modelContext: modelContext)
        )
    }
}

private struct AccountTypeSelectionView: View {
    let accountTypes: [OnboardingAccountType]
    @Binding var selectedProvider: MailProvider?
    let isDisabled: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Connect email")
                .font(.headline)
                .accessibilityAddTraits(.isHeader)

            ForEach(accountTypes) { accountType in
                accountTypeButton(accountType)
            }
        }
        .disabled(isDisabled)
    }

    @ViewBuilder
    private func accountTypeButton(_ accountType: OnboardingAccountType) -> some View {
        if selectedProvider == accountType.provider {
            button(accountType)
                .buttonStyle(.borderedProminent)
        } else {
            button(accountType)
                .buttonStyle(.bordered)
        }
    }

    private func button(_ accountType: OnboardingAccountType) -> some View {
        Button {
            selectedProvider = accountType.provider
        } label: {
            Label(accountType.displayName, systemImage: iconName(for: accountType.provider))
        }
        .accessibilityLabel("\(accountType.displayName) account type")
    }

    private func iconName(for provider: MailProvider) -> String {
        provider == .imap ? "server.rack" : "envelope"
    }
}

private struct ProviderUnavailableView: View {
    let provider: MailProvider

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("\(displayName) connection", systemImage: "clock")
                .font(.headline)
                .accessibilityAddTraits(.isHeader)

            Text("\(displayName) sign-in will be added in a later provider flow.")
                .font(.callout)
                .foregroundStyle(.secondary)
        }
    }

    private var displayName: String {
        switch provider {
        case .gmail:
            return "Gmail"
        case .outlook:
            return "Outlook"
        case .imap:
            return "IMAP"
        }
    }
}

private struct IMAPConnectionFormView: View {
    let explanation: String
    @Binding var form: IMAPConnectionForm
    @Binding var portText: String
    let state: OnboardingIMAPConnectionState?
    let message: String
    let isSubmitting: Bool
    let onSubmit: () -> Void

    private var password: Binding<String> {
        Binding(
            get: { form.password.rawValue },
            set: { form.password = SecretValue($0) }
        )
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("IMAP details")
                .font(.headline)
                .accessibilityAddTraits(.isHeader)

            Text(explanation)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            TextField("Email address", text: $form.emailAddress)
                #if os(iOS)
                .textInputAutocapitalization(.never)
                .keyboardType(.emailAddress)
                #endif
                .textContentType(.emailAddress)

            TextField("Incoming mail server", text: $form.incomingServer)
                #if os(iOS)
                .textInputAutocapitalization(.never)
                #endif

            TextField("Port", text: $portText)
                #if os(iOS)
                .keyboardType(.numberPad)
                #endif

            TextField("Username", text: $form.username)
                #if os(iOS)
                .textInputAutocapitalization(.never)
                #endif

            SecureField("Password", text: password)
                .textContentType(.password)

            Button(action: onSubmit) {
                Label("Connect IMAP", systemImage: "checkmark.shield")
            }
            .buttonStyle(.borderedProminent)
            .disabled(isSubmitting)

            if message.isEmpty == false {
                Text(message)
                    .font(.callout)
                    .foregroundStyle(messageColor)
                    .accessibilityLabel(message)
            }
        }
        .disabled(isSubmitting)
    }

    private var messageColor: Color {
        switch state {
        case .connected:
            return .green
        case .failed:
            return .red
        case .idle, .connecting, nil:
            return .secondary
        }
    }
}
