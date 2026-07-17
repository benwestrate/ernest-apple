import SwiftUI
import SwiftData

struct OnboardingEntryView: View {
    let productName: String
    let makeAccountConnectionService: () -> MailAccountConnectionServicing
    let makeProviderAuthorizationService: (MailProvider) -> ProviderAuthorizationServicing
    let onAccountLimitUpgradeRequested: () -> Void
    let onOnboardingCompleted: () -> Void
    let makeAgentConfigurationRepository: (ModelContext) -> AgentConfigurationRepository
    @Environment(\.modelContext) private var modelContext
    private let selectionState: OnboardingAccountSelectionState
    @State private var form: IMAPConnectionForm
    @State private var portText: String
    @State private var selectedProvider: MailProvider?
    @State private var flow: IMAPOnboardingFlow?
    @State private var gmailFlow: GmailOnboardingFlow?
    @State private var outlookFlow: OutlookOnboardingFlow?
    @State private var isSubmittingIMAPConnection = false
    @State private var isSubmittingGmailConnection = false
    @State private var isSubmittingOutlookConnection = false
    @State private var isSubmittingStarterAgentSetup = false
    @State private var submissionTask: Task<Void, Never>?
    @State private var submissionID: UUID?
    @State private var starterAgentFlow: StarterAgentSetupFlow?

    init(
        productName: String,
        selectionState: OnboardingAccountSelectionState = .default,
        initialSelectedProvider: MailProvider? = nil,
        initialIMAPForm: IMAPConnectionForm = .empty,
        makeAccountConnectionService: @escaping () -> MailAccountConnectionServicing,
        makeProviderAuthorizationService: @escaping (MailProvider) -> ProviderAuthorizationServicing,
        onAccountLimitUpgradeRequested: @escaping () -> Void = {},
        onOnboardingCompleted: @escaping () -> Void = {},
        makeAgentConfigurationRepository: @escaping (ModelContext) -> AgentConfigurationRepository = {
            SwiftDataAgentConfigurationRepository(modelContext: $0)
        }
    ) {
        self.productName = productName
        self.selectionState = selectionState
        self.makeAccountConnectionService = makeAccountConnectionService
        self.makeProviderAuthorizationService = makeProviderAuthorizationService
        self.onAccountLimitUpgradeRequested = onAccountLimitUpgradeRequested
        self.onOnboardingCompleted = onOnboardingCompleted
        self.makeAgentConfigurationRepository = makeAgentConfigurationRepository
        _form = State(initialValue: initialIMAPForm)
        _portText = State(initialValue: String(initialIMAPForm.port))
        _selectedProvider = State(initialValue: initialSelectedProvider)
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

                    if let connectedAccount {
                        ConnectedAccountSummaryView(account: connectedAccount)

                        StarterAgentSetupView(
                            flow: starterAgentFlow ?? makeStarterAgentSetupFlow(),
                            isSubmitting: isSubmittingStarterAgentSetup,
                            onAccept: acceptStarterAgentSetup,
                            onRetry: acceptStarterAgentSetup,
                            onContinueSafely: continueSafelyWithoutAgents
                        )
                    } else {
                        selectedProviderConnectionView

                        AccountTypeSelectionView(
                            accountTypes: selectionState.supportedAccountTypes,
                            selectedProvider: $selectedProvider,
                            isDisabled: isSubmittingIMAPConnection || isSubmittingGmailConnection || isSubmittingOutlookConnection
                        )
                    }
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
            submissionID = nil
            isSubmittingIMAPConnection = false
            isSubmittingGmailConnection = false
            isSubmittingOutlookConnection = false
            isSubmittingStarterAgentSetup = false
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

    private var connectedAccount: ConnectedMailAccount? {
        switch selectedProvider {
        case .imap:
            if case .connected(let account) = flow?.state {
                return account
            }
        case .gmail:
            if case .connected(let account) = gmailFlow?.state {
                return account
            }
        case .outlook:
            if case .connected(let account) = outlookFlow?.state {
                return account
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
        guard submissionTask == nil else {
            return
        }

        isSubmittingIMAPConnection = true
        var submittedForm = form
        let submittedPortText = portText
        let submittedPort = Int(submittedPortText.trimmingCharacters(in: .whitespacesAndNewlines))
        submittedForm.port = submittedPort ?? 0
        let startingFlow = flow ?? makeIMAPOnboardingFlow()
        let taskID = UUID()
        submissionID = taskID

        submissionTask = Task {
            defer {
                if submissionID == taskID {
                    isSubmittingIMAPConnection = false
                    submissionTask = nil
                    submissionID = nil
                }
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
        guard submissionTask == nil else {
            return
        }

        isSubmittingGmailConnection = true
        let startingFlow = gmailFlow ?? makeGmailOnboardingFlow()
        let taskID = UUID()
        submissionID = taskID

        submissionTask = Task {
            defer {
                if submissionID == taskID {
                    isSubmittingGmailConnection = false
                    submissionTask = nil
                    submissionID = nil
                }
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
        guard submissionTask == nil else {
            return
        }

        isSubmittingOutlookConnection = true
        let startingFlow = outlookFlow ?? makeOutlookOnboardingFlow()
        let taskID = UUID()
        submissionID = taskID

        submissionTask = Task {
            defer {
                if submissionID == taskID {
                    isSubmittingOutlookConnection = false
                    submissionTask = nil
                    submissionID = nil
                }
            }
            var submittedFlow = startingFlow
            await submittedFlow.authorizeFromUserInterface()
            guard Task.isCancelled == false else {
                return
            }
            outlookFlow = submittedFlow
        }
    }

    private func acceptStarterAgentSetup() {
        guard isSubmittingStarterAgentSetup == false else {
            return
        }

        isSubmittingStarterAgentSetup = true
        var submittedFlow = starterAgentFlow ?? makeStarterAgentSetupFlow()
        submittedFlow.acceptSuggestedSetup()
        starterAgentFlow = submittedFlow
        isSubmittingStarterAgentSetup = false

        if submittedFlow.state.hasFinishedSetupStep {
            onOnboardingCompleted()
        }
    }

    private func continueSafelyWithoutAgents() {
        var submittedFlow = starterAgentFlow ?? makeStarterAgentSetupFlow()
        submittedFlow.continueSafelyWithoutAgents()
        starterAgentFlow = submittedFlow
        onOnboardingCompleted()
    }

    private func makeStarterAgentSetupFlow() -> StarterAgentSetupFlow {
        StarterAgentSetupFlow(
            repository: makeAgentConfigurationRepository(modelContext)
        )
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

private struct ConnectedAccountSummaryView: View {
    let account: ConnectedMailAccount

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Account connected", systemImage: "checkmark.shield")
                .font(.headline)
                .foregroundStyle(.green)
                .accessibilityAddTraits(.isHeader)

            Text(account.displayName)
                .font(.subheadline)

            Text("Next, choose the starter agents that help Ernest sort the first inbox.")
                .font(.callout)
                .foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Account connected. Next, choose starter agents.")
    }
}

private struct StarterAgentSetupView: View {
    let flow: StarterAgentSetupFlow
    let isSubmitting: Bool
    let onAccept: () -> Void
    let onRetry: () -> Void
    let onContinueSafely: () -> Void

    var body: some View {
        let presentation = StarterAgentSetupPresentation(flow: flow)

        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 6) {
                Text(presentation.title)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .accessibilityAddTraits(.isHeader)

                Text(presentation.subtitle)
                    .font(.body)
                    .foregroundStyle(.secondary)

                Text(presentation.acceptFirstCustomizeLaterCopy)
                    .font(.callout)
                    .foregroundStyle(.secondary)
            }

            VStack(alignment: .leading, spacing: 10) {
                ForEach(presentation.suggestionRows) { row in
                    StarterAgentSuggestionRow(row: row)
                }
            }

            Text(presentation.message)
                .font(.callout)
                .foregroundStyle(presentation.messageColor)
                .accessibilityLabel(presentation.message)

            HStack(spacing: 12) {
                Button(action: primaryAction(for: presentation)) {
                    Label(presentation.primaryButtonLabel, systemImage: presentation.primaryButtonSystemImage)
                }
                .buttonStyle(.borderedProminent)
                .disabled(isSubmitting || presentation.primaryActionDisabled)
                .accessibilityLabel(presentation.primaryButtonAccessibilityLabel)

                if presentation.showsSafeContinuation {
                    Button(action: onContinueSafely) {
                        Text(presentation.safeContinuationLabel)
                    }
                    .buttonStyle(.bordered)
                    .disabled(isSubmitting)
                    .accessibilityLabel(presentation.safeContinuationAccessibilityLabel)
                }
            }
        }
        .disabled(isSubmitting)
    }

    private func primaryAction(for presentation: StarterAgentSetupPresentation) -> () -> Void {
        presentation.primaryActionIsRetry ? onRetry : onAccept
    }
}

private struct StarterAgentSuggestionRow: View {
    let row: StarterAgentSuggestionRowPresentation

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: row.systemImage)
                .foregroundStyle(.tint)
                .frame(width: 24)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 2) {
                Text(row.title)
                    .font(.headline)

                Text(row.purpose)
                    .font(.callout)
                    .foregroundStyle(.secondary)
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(row.title). \(row.purpose)")
    }
}

struct StarterAgentSetupPresentation {
    let title = "Suggested starter agents"
    let subtitle = "Ernest can begin with a small default setup that handles common email patterns."
    let acceptFirstCustomizeLaterCopy: String
    let suggestionRows: [StarterAgentSuggestionRowPresentation]
    let message: String
    let messageColor: Color
    let primaryButtonLabel: String
    let primaryButtonSystemImage: String
    let primaryButtonAccessibilityLabel: String
    let primaryActionIsRetry: Bool
    let primaryActionDisabled: Bool
    let showsSafeContinuation: Bool
    let safeContinuationLabel: String
    let safeContinuationAccessibilityLabel: String

    init(flow: StarterAgentSetupFlow) {
        acceptFirstCustomizeLaterCopy = flow.acceptFirstCustomizeLaterCopy
        suggestionRows = flow.suggestions.map(StarterAgentSuggestionRowPresentation.init(template:))
        message = flow.userFacingMessage

        switch flow.state {
        case .ready:
            messageColor = .secondary
            primaryButtonLabel = "Accept starter setup"
            primaryButtonSystemImage = "checkmark.circle"
            primaryButtonAccessibilityLabel = "Accept suggested starter agents"
            primaryActionIsRetry = false
            primaryActionDisabled = false
            showsSafeContinuation = false
            safeContinuationLabel = ""
            safeContinuationAccessibilityLabel = ""
        case .saving:
            messageColor = .secondary
            primaryButtonLabel = "Saving"
            primaryButtonSystemImage = "hourglass"
            primaryButtonAccessibilityLabel = "Saving starter agents"
            primaryActionIsRetry = false
            primaryActionDisabled = true
            showsSafeContinuation = false
            safeContinuationLabel = ""
            safeContinuationAccessibilityLabel = ""
        case .completed:
            messageColor = .green
            primaryButtonLabel = "Continue"
            primaryButtonSystemImage = "arrow.right.circle"
            primaryButtonAccessibilityLabel = "Continue to first inbox"
            primaryActionIsRetry = false
            primaryActionDisabled = true
            showsSafeContinuation = false
            safeContinuationLabel = ""
            safeContinuationAccessibilityLabel = ""
        case .failed(let failure):
            messageColor = .red
            primaryButtonLabel = failure.recoveryActionLabel
            primaryButtonSystemImage = "arrow.clockwise"
            primaryButtonAccessibilityLabel = failure.recoveryActionLabel
            primaryActionIsRetry = true
            primaryActionDisabled = false
            showsSafeContinuation = true
            safeContinuationLabel = failure.safeContinuationLabel
            safeContinuationAccessibilityLabel = failure.safeContinuationLabel
        case .continuedWithoutAgents:
            messageColor = .secondary
            primaryButtonLabel = "Continue"
            primaryButtonSystemImage = "arrow.right.circle"
            primaryButtonAccessibilityLabel = "Continue to first inbox"
            primaryActionIsRetry = false
            primaryActionDisabled = true
            showsSafeContinuation = false
            safeContinuationLabel = ""
            safeContinuationAccessibilityLabel = ""
        }
    }
}

struct StarterAgentSuggestionRowPresentation: Equatable, Identifiable {
    let id: PredefinedAgentTemplateID
    let title: String
    let purpose: String
    let systemImage: String

    init(template: PredefinedAgentTemplate) {
        id = template.id
        title = template.displayName
        purpose = template.purpose
        switch template.id {
        case .forMe:
            systemImage = "person.crop.circle.badge.exclamationmark"
        case .purchases:
            systemImage = "creditcard"
        case .toDo:
            systemImage = "checklist"
        case .marketing:
            systemImage = "megaphone"
        }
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
    private enum FocusedField: Hashable {
        case emailAddress
        case incomingServer
        case port
        case username
        case password
    }

    let explanation: String
    @Binding var form: IMAPConnectionForm
    @Binding var portText: String
    let state: OnboardingIMAPConnectionState?
    let message: String
    let isSubmitting: Bool
    let onSubmit: () -> Void
    @FocusState private var focusedField: FocusedField?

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
                .focused($focusedField, equals: .emailAddress)
                .submitLabel(.next)
                .onSubmit { focusedField = .incomingServer }

            TextField("Incoming mail server", text: $form.incomingServer)
                #if os(iOS)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                #endif
                .focused($focusedField, equals: .incomingServer)
                .submitLabel(.next)
                .onSubmit { focusedField = .port }

            TextField("Port", text: $portText)
                #if os(iOS)
                .keyboardType(.numberPad)
                #endif
                .focused($focusedField, equals: .port)
                .submitLabel(.next)
                .onSubmit { focusedField = .username }

            TextField("Username", text: $form.username)
                #if os(iOS)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                #endif
                .focused($focusedField, equals: .username)
                .submitLabel(.next)
                .onSubmit { focusedField = .password }

            SecureField("Password", text: password)
                .textContentType(.password)
                .focused($focusedField, equals: .password)
                .submitLabel(.done)
                .onSubmit(onSubmit)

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
        #if os(iOS)
        .scrollDismissesKeyboard(.interactively)
        #endif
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
