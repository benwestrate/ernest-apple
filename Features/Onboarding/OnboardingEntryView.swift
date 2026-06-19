import SwiftUI
import SwiftData

struct OnboardingEntryView: View {
    let productName: String
    let makeAccountConnectionService: () -> MailAccountConnectionServicing
    let makeProviderAuthorizationService: (MailProvider) -> ProviderAuthorizationServicing
    let onAccountLimitUpgradeRequested: () -> Void
    @Environment(\.modelContext) private var modelContext
    private let selectionState: OnboardingAccountSelectionState
    @State private var form = IMAPConnectionForm.empty
    @State private var portText = "993"
    @State private var selectedProvider: MailProvider?
    @State private var flow: IMAPOnboardingFlow?
    @State private var gmailFlow: GmailOnboardingFlow?
    @State private var outlookFlow: OutlookOnboardingFlow?
    @State private var isSubmittingIMAPConnection = false
    @State private var isSubmittingGmailConnection = false
    @State private var isSubmittingOutlookConnection = false
    @State private var submissionTask: Task<Void, Never>?

    init(
        productName: String,
        selectionState: OnboardingAccountSelectionState = .default,
        makeAccountConnectionService: @escaping () -> MailAccountConnectionServicing,
        makeProviderAuthorizationService: @escaping (MailProvider) -> ProviderAuthorizationServicing,
        onAccountLimitUpgradeRequested: @escaping () -> Void = {}
    ) {
        self.productName = productName
        self.selectionState = selectionState
        self.makeAccountConnectionService = makeAccountConnectionService
        self.makeProviderAuthorizationService = makeProviderAuthorizationService
        self.onAccountLimitUpgradeRequested = onAccountLimitUpgradeRequested
    }

    var body: some View {
        GeometryReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text(productName)
                        .font(.largeTitle)
                        .fontWeight(.semibold)
                        .accessibilityAddTraits(.isHeader)

                    Text("Your calm email workspace starts here.")
                        .font(.body)
                        .foregroundStyle(.secondary)

                    selectedProviderConnectionView

                    AccountTypeSelectionView(
                        accountTypes: selectionState.supportedAccountTypes,
                        selectedProvider: $selectedProvider,
                        isDisabled: isSubmittingIMAPConnection || isSubmittingGmailConnection || isSubmittingOutlookConnection
                    )
                }
                .padding()
                .frame(maxWidth: 520, alignment: .leading)
                .frame(minHeight: proxy.size.height, alignment: .topLeading)
            }
            .background(onboardingBackground)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .onDisappear {
            submissionTask?.cancel()
            submissionTask = nil
            isSubmittingIMAPConnection = false
            isSubmittingGmailConnection = false
            isSubmittingOutlookConnection = false
        }
        .task {
            let processor = SwiftDataSecretCleanupScheduler(modelContext: modelContext)
            makeIMAPOnboardingFlow().processPendingSecretCleanup(using: processor)
            makeGmailOnboardingFlow().processPendingSecretCleanup(using: processor)
            makeOutlookOnboardingFlow().processPendingSecretCleanup(using: processor)
        }
    }

    @ViewBuilder
    private var selectedProviderConnectionView: some View {
        if let presentation = activeAccountLimitPresentation {
            AccountLimitBlockedView(
                presentation: presentation,
                onUpgrade: requestAccountLimitUpgrade,
                onCancel: cancelAccountLimitBlock
            )
        } else if selectedProvider == .imap {
            IMAPConnectionFormView(
                explanation: imapConnectionExplanation,
                form: $form,
                portText: $portText,
                state: isSubmittingIMAPConnection ? .connecting : flow?.state,
                message: isSubmittingIMAPConnection ? "Connecting IMAP account..." : (flow?.userFacingMessage ?? ""),
                isSubmitting: isSubmittingIMAPConnection,
                onSubmit: submitIMAPConnection
            )
        } else if selectedProvider == .gmail {
            GmailAuthorizationView(
                explanation: gmailConnectionExplanation,
                authorizationExplanation: gmailFlow?.authorizationExplanation ?? "Google authorization is required before Ask Ernest can connect Gmail.",
                state: isSubmittingGmailConnection ? .authorizing : gmailFlow?.state,
                message: isSubmittingGmailConnection ? "Opening Google authorization..." : (gmailFlow?.userFacingMessage ?? ""),
                isSubmitting: isSubmittingGmailConnection,
                onSubmit: submitGmailAuthorization
            )
        } else if selectedProvider == .outlook {
            OutlookAuthorizationView(
                explanation: outlookConnectionExplanation,
                authorizationExplanation: outlookFlow?.authorizationExplanation ?? "Microsoft authorization is required before Ask Ernest can connect Outlook.",
                state: isSubmittingOutlookConnection ? .authorizing : outlookFlow?.state,
                message: isSubmittingOutlookConnection ? "Opening Microsoft authorization..." : (outlookFlow?.userFacingMessage ?? ""),
                isSubmitting: isSubmittingOutlookConnection,
                onSubmit: submitOutlookAuthorization
            )
        } else if let selectedProvider {
            ProviderUnavailableView(provider: selectedProvider)
        }
    }

    private var activeAccountLimitPresentation: AccountConnectionLimitPresentation? {
        switch selectedProvider {
        case .imap:
            if case .blockedByAccountLimit(let presentation) = flow?.state {
                return presentation
            }
        case .gmail:
            if case .blockedByAccountLimit(let presentation) = gmailFlow?.state {
                return presentation
            }
        case .outlook:
            if case .blockedByAccountLimit(let presentation) = outlookFlow?.state {
                return presentation
            }
        case nil:
            return nil
        }

        return nil
    }

    private var onboardingBackground: Color {
        #if os(iOS)
        Color(uiColor: .systemBackground)
        #elseif os(macOS)
        Color(nsColor: .windowBackgroundColor)
        #else
        Color.clear
        #endif
    }

    private var imapConnectionExplanation: String {
        selectionState.supportedAccountTypes.first { $0.provider == .imap }?.connectionExplanation ?? ""
    }

    private var gmailConnectionExplanation: String {
        selectionState.supportedAccountTypes.first { $0.provider == .gmail }?.connectionExplanation ?? ""
    }

    private var outlookConnectionExplanation: String {
        selectionState.supportedAccountTypes.first { $0.provider == .outlook }?.connectionExplanation ?? ""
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
            defer {
                isSubmittingIMAPConnection = false
                submissionTask = nil
            }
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
        }
    }

    private func requestAccountLimitUpgrade() {
        onAccountLimitUpgradeRequested()
    }

    private func cancelAccountLimitBlock() {
        selectedProvider = nil
    }

    private func submitGmailAuthorization() {
        guard isSubmittingGmailConnection == false else {
            return
        }

        isSubmittingGmailConnection = true
        let startingFlow = gmailFlow ?? makeGmailOnboardingFlow()

        submissionTask = Task {
            defer {
                isSubmittingGmailConnection = false
                submissionTask = nil
            }
            var submittedFlow = startingFlow
            await submittedFlow.authorizeFromUserInterface()
            guard Task.isCancelled == false else {
                return
            }
            gmailFlow = submittedFlow
        }
    }

    private func submitOutlookAuthorization() {
        guard isSubmittingOutlookConnection == false else {
            return
        }

        isSubmittingOutlookConnection = true
        let startingFlow = outlookFlow ?? makeOutlookOnboardingFlow()

        submissionTask = Task {
            defer {
                isSubmittingOutlookConnection = false
                submissionTask = nil
            }
            var submittedFlow = startingFlow
            await submittedFlow.authorizeFromUserInterface()
            guard Task.isCancelled == false else {
                return
            }
            outlookFlow = submittedFlow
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

    private func makeGmailOnboardingFlow() -> GmailOnboardingFlow {
        GmailOnboardingFlow(
            authorizationService: makeProviderAuthorizationService(.gmail),
            accountRepository: SwiftDataMailAccountRepository(modelContext: modelContext),
            secretStore: KeychainSecureSecretStore(),
            secretCleanupScheduler: SwiftDataSecretCleanupScheduler(modelContext: modelContext)
        )
    }

    private func makeOutlookOnboardingFlow() -> OutlookOnboardingFlow {
        OutlookOnboardingFlow(
            authorizationService: makeProviderAuthorizationService(.outlook),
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
        switch provider {
        case .imap:
            return "server.rack"
        case .gmail:
            return "person.crop.circle.badge.checkmark"
        case .outlook:
            return "envelope"
        }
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

private struct AccountLimitBlockedView: View {
    let presentation: AccountConnectionLimitPresentation
    let onUpgrade: () -> Void
    let onCancel: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label(presentation.title, systemImage: "lock")
                .font(.headline)
                .accessibilityAddTraits(.isHeader)

            Text(presentation.message)
                .font(.callout)
                .foregroundStyle(.secondary)
                .accessibilityLabel(presentation.accessibilityLabel)

            HStack(spacing: 12) {
                Button(action: onUpgrade) {
                    Label(presentation.upgradeButtonLabel, systemImage: "arrow.up.circle")
                }
                .buttonStyle(.borderedProminent)

                Button(action: onCancel) {
                    Text(presentation.cancelButtonLabel)
                }
                .buttonStyle(.bordered)
            }
        }
    }
}

private struct GmailAuthorizationView: View {
    let explanation: String
    let authorizationExplanation: String
    let state: OnboardingGmailConnectionState?
    let message: String
    let isSubmitting: Bool
    let onSubmit: () -> Void

    var body: some View {
        let presentation = GmailAuthorizationPresentation(state: state, message: message)

        VStack(alignment: .leading, spacing: 12) {
            Text(presentation.title)
                .font(.headline)
                .accessibilityAddTraits(.isHeader)

            Text(explanation)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(authorizationExplanation)
                .font(.callout)
                .foregroundStyle(.secondary)

            Button(action: onSubmit) {
                Label(presentation.retryButtonLabel, systemImage: presentation.retryButtonSystemImage)
            }
            .buttonStyle(.borderedProminent)
            .disabled(isSubmitting)
            .accessibilityLabel(presentation.retryButtonAccessibilityLabel)

            if message.isEmpty == false {
                Text(message)
                    .font(.callout)
                    .foregroundStyle(messageColor)
                    .accessibilityLabel(presentation.messageAccessibilityLabel)
            }
        }
        .disabled(isSubmitting)
    }

    private var messageColor: Color {
        switch state {
        case .connected:
            return .green
        case .blockedByAccountLimit:
            return .secondary
        case .failed:
            return .red
        case .idle, .authorizing, nil:
            return .secondary
        }
    }
}

struct GmailAuthorizationPresentation: Equatable {
    let title = "Gmail authorization"
    let retryButtonLabel = "Connect Gmail"
    let retryButtonSystemImage = "checkmark.shield"
    let retryButtonAccessibilityLabel: String
    let messageAccessibilityLabel: String

    init(state: OnboardingGmailConnectionState?, message: String) {
        retryButtonAccessibilityLabel = Self.retryButtonAccessibilityLabel(for: state)
        messageAccessibilityLabel = message
    }

    private static func retryButtonAccessibilityLabel(for state: OnboardingGmailConnectionState?) -> String {
        guard case .failed(let failure) = state else {
            return "Connect Gmail"
        }

        return failure.isRetryable ? "Retry Gmail authorization" : "Connect Gmail"
    }
}

private struct OutlookAuthorizationView: View {
    let explanation: String
    let authorizationExplanation: String
    let state: OnboardingOutlookConnectionState?
    let message: String
    let isSubmitting: Bool
    let onSubmit: () -> Void

    var body: some View {
        let presentation = OutlookAuthorizationPresentation(state: state, message: message)

        VStack(alignment: .leading, spacing: 12) {
            Text(presentation.title)
                .font(.headline)
                .accessibilityAddTraits(.isHeader)

            Text(explanation)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(authorizationExplanation)
                .font(.callout)
                .foregroundStyle(.secondary)

            Button(action: onSubmit) {
                Label(presentation.retryButtonLabel, systemImage: presentation.retryButtonSystemImage)
            }
            .buttonStyle(.borderedProminent)
            .disabled(isSubmitting)
            .accessibilityLabel(presentation.retryButtonAccessibilityLabel)

            if message.isEmpty == false {
                Text(message)
                    .font(.callout)
                    .foregroundStyle(messageColor)
                    .accessibilityLabel(presentation.messageAccessibilityLabel)
            }
        }
        .disabled(isSubmitting)
    }

    private var messageColor: Color {
        switch state {
        case .connected:
            return .green
        case .blockedByAccountLimit:
            return .secondary
        case .failed:
            return .red
        case .idle, .authorizing, nil:
            return .secondary
        }
    }
}

struct OutlookAuthorizationPresentation: Equatable {
    let title = "Outlook authorization"
    let retryButtonLabel = "Connect Outlook"
    let retryButtonSystemImage = "checkmark.shield"
    let retryButtonAccessibilityLabel: String
    let messageAccessibilityLabel: String

    init(state: OnboardingOutlookConnectionState?, message: String) {
        retryButtonAccessibilityLabel = Self.retryButtonAccessibilityLabel(for: state)
        messageAccessibilityLabel = message
    }

    private static func retryButtonAccessibilityLabel(for state: OnboardingOutlookConnectionState?) -> String {
        guard case .failed(let failure) = state else {
            return "Connect Outlook"
        }

        return failure.isRetryable ? "Retry Outlook authorization" : "Connect Outlook"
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
        case .blockedByAccountLimit:
            return .secondary
        case .failed:
            return .red
        case .idle, .connecting, nil:
            return .secondary
        }
    }
}
