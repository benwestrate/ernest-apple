import SwiftUI
import SwiftData

struct RootView: View {
    private let configuration: AppShellConfiguration
    private let platform: AppPlatform
    private let makeTriageDashboardDataSource: () -> any TriageDashboardDataSource
    @Environment(\.modelContext) private var modelContext
    @State private var navigationState: AppNavigationState

    init(
        configuration: AppShellConfiguration = .initial,
        platform: AppPlatform = .current,
        makeTriageDashboardDataSource: @escaping () -> any TriageDashboardDataSource = {
            EmptyTriageDashboardDataSource()
        }
    ) {
        self.configuration = configuration
        self.platform = platform
        self.makeTriageDashboardDataSource = makeTriageDashboardDataSource
        _navigationState = State(initialValue: AppNavigationState(initialRoute: configuration.initialRoute))
    }

    var body: some View {
        Group {
            switch AppPlatform.currentNavigationStyle(for: platform) {
            case .stack:
                phoneShell
            case .sidebar:
                macShell
            }
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel(configuration.accessibilityLabel)
        .task {
            restorePersistedOnboardingCompletion()
            processPendingSecretCleanup()
        }
    }

    @ViewBuilder
    private var phoneShell: some View {
        if navigationState.isOnboarding {
            NavigationStack {
                routeContent(for: .onboarding)
                    .navigationTitle(configuration.productName)
                    #if os(iOS)
                    .navigationBarTitleDisplayMode(.inline)
                    #endif
            }
        } else {
            TabView(selection: $navigationState.selectedRoute) {
                phoneTab(for: .triage)
                phoneTab(for: .search)
                phoneTab(for: .compose)
            }
        }
    }

    private func phoneTab(for route: AppRoute) -> some View {
        NavigationStack {
            routeContent(for: route)
                .navigationTitle(route.title)
                #if os(iOS)
                .navigationBarTitleDisplayMode(.large)
                #endif
        }
        .tabItem {
            Label(route.title, systemImage: route.systemImage)
        }
        .tag(route)
    }

    private var macShell: some View {
        NavigationSplitView {
            List {
                Section("Ask Ernest") {
                    Button {
                        navigationState.selectedRoute = .onboarding
                    } label: {
                        Label("Getting Started", systemImage: "sparkles")
                    }
                }

                Section("Inbox") {
                    Button {
                        navigationState.selectedRoute = .triage
                    } label: {
                        Label("Triage", systemImage: "checklist")
                    }
                }

                Section("Workspace") {
                    Button {
                        navigationState.selectedRoute = .macWorkspace
                    } label: {
                        Label("Workspace", systemImage: "rectangle.split.3x1")
                    }
                }
            }
            .listStyle(.sidebar)
            .navigationTitle(configuration.productName)
        } detail: {
            ZStack(alignment: .topLeading) {
                detailBackground
                routeContent(for: navigationState.selectedRoute)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            }
        }
        .toolbar {
            ToolbarItemGroup(placement: .automatic) {
                Button {
                    // Compose action
                } label: {
                    Label("Compose", systemImage: "square.and.pencil")
                }

                Button {
                    // Refresh action
                } label: {
                    Label("Refresh", systemImage: "arrow.clockwise")
                }
            }

            ToolbarItem(placement: .automatic) {
                TextField("Search", text: .constant(""))
                    .frame(minWidth: 160)
            }
        }
    }

    private var detailBackground: some View {
        #if os(iOS)
        Color(uiColor: .systemBackground)
            .ignoresSafeArea()
        #elseif os(macOS)
        Color(nsColor: .windowBackgroundColor)
            .ignoresSafeArea()
        #else
        Color.clear
            .ignoresSafeArea()
        #endif
    }

    private func routeButton(_ title: String, systemImage: String, route: AppRoute) -> some View {
        Button {
            navigationState.selectedRoute = route
        } label: {
            Label(title, systemImage: systemImage)
        }
    }

    @ViewBuilder
    private func routeContent(for route: AppRoute) -> some View {
        switch route {
        case .onboarding:
            #if DEBUG
            let harnessConfiguration = IMAPHarnessRuntimeConfiguration.fromProcessInfo()
            #endif
            OnboardingEntryView(
                productName: configuration.productName,
                initialSelectedProvider: {
                    #if DEBUG
                    return harnessConfiguration.manualEntryForm() == nil ? nil : .imap
                    #else
                    return nil
                    #endif
                }(),
                initialIMAPForm: {
                    #if DEBUG
                    return harnessConfiguration.manualEntryForm() ?? .empty
                    #else
                    return .empty
                    #endif
                }(),
                makeAccountConnectionService: makeAccountConnectionService,
                makeProviderAuthorizationService: makeProviderAuthorizationService,
                onOnboardingCompleted: completeOnboarding
            )
        case .triage:
            if platform == .phone {
                TriageDashboardView(dataSource: makeTriageDashboardDataSource())
            } else {
                PlaceholderRouteView(
                    title: "Triage",
                    message: "Your priority inbox will appear here."
                )
            }
        case .search:
            PlaceholderRouteView(
                title: "Search",
                message: "Search is not available yet. Your triaged inbox remains ready when you return."
            )
        case .compose:
            PlaceholderRouteView(
                title: "Compose",
                message: "Compose is not available yet. No message will be sent without your action."
            )
        case .macWorkspace:
            PlaceholderRouteView(
                title: "Workspace",
                message: "Your Mac email workspace will appear here."
            )
        }
    }

    private func makeAccountConnectionService() -> MailAccountConnectionServicing {
        #if DEBUG
        let harnessConfiguration = IMAPHarnessRuntimeConfiguration.fromProcessInfo()
        if let tlsConfiguration = harnessConfiguration.tlsConfiguration() {
            print("AskErnest IMAP harness TLS pinning enabled.")
            return IMAPAccountConnectionService(
                authenticator: NetworkIMAPAuthenticator(tlsConfiguration: tlsConfiguration)
            )
        }
        if harnessConfiguration.isEnabled {
            print("AskErnest IMAP harness requested but no certificate was available.")
        }
        #endif

        return IMAPAccountConnectionService()
    }

    private func makeProviderAuthorizationService(for provider: MailProvider) -> ProviderAuthorizationServicing {
        switch provider {
        case .gmail:
            return GmailAccountAuthorizationService()
        case .outlook:
            return OutlookAccountAuthorizationService()
        case .imap:
            return UnavailableProviderAuthorizationService()
        }
    }

    private func completeOnboarding() {
        navigationState.completeOnboarding()
    }

    private func restorePersistedOnboardingCompletion() {
        guard platform == .phone, navigationState.isOnboarding else {
            return
        }

        let hasPersistedAccount = (try? modelContext.fetch(FetchDescriptor<PersistedMailAccount>()))?.isEmpty == false
        navigationState.restoreOnboardingCompletionIfNeeded(hasPersistedAccount: hasPersistedAccount)
    }

    private func processPendingSecretCleanup() {
        let secretStore = KeychainSecureSecretStore()
        try? SwiftDataSecretCleanupScheduler(modelContext: modelContext)
            .processPendingCleanup(using: secretStore)
        guard let activeSecretReferences = try? activeSecretReferences() else {
            return
        }
        try? FileBackedSecretCleanupFallback()
            .processPendingCleanup(using: secretStore, protecting: activeSecretReferences)
    }

    private func activeSecretReferences() throws -> Set<StoredSecretReference> {
        let accounts = try modelContext.fetch(FetchDescriptor<PersistedMailAccount>())
        return Set(
            accounts.compactMap { account in
                account.secretReferenceIdentifier.isEmpty
                    ? nil
                    : StoredSecretReference(identifier: account.secretReferenceIdentifier)
            }
        )
    }
}

#if DEBUG
struct IMAPHarnessRuntimeConfiguration: Equatable {
    let isEnabled: Bool
    let emailAddress: String?
    let host: String?
    let port: String?
    let username: String?
    let password: String?
    let certificateDERBase64: String?
    let certificateDERPath: String?

    static func fromEnvironment(
        _ environment: [String: String] = ProcessInfo.processInfo.environment
    ) -> IMAPHarnessRuntimeConfiguration {
        fromProcessInfo(arguments: [], environment: environment)
    }

    static func fromProcessInfo(
        arguments: [String] = ProcessInfo.processInfo.arguments,
        environment: [String: String] = ProcessInfo.processInfo.environment
    ) -> IMAPHarnessRuntimeConfiguration {
        IMAPHarnessRuntimeConfiguration(
            isEnabled: Self.value("ASK_ERNEST_IMAP_HARNESS", argument: "ask-ernest-imap-harness", in: environment, arguments: arguments) == "1",
            emailAddress: Self.value("ASK_ERNEST_IMAP_EMAIL", argument: "ask-ernest-imap-email", in: environment, arguments: arguments),
            host: Self.value("ASK_ERNEST_IMAP_HOST", argument: "ask-ernest-imap-host", in: environment, arguments: arguments),
            port: Self.value("ASK_ERNEST_IMAP_PORT", argument: "ask-ernest-imap-port", in: environment, arguments: arguments),
            username: Self.value("ASK_ERNEST_IMAP_USERNAME", argument: "ask-ernest-imap-username", in: environment, arguments: arguments),
            password: Self.value("ASK_ERNEST_IMAP_PASSWORD", argument: "ask-ernest-imap-password", in: environment, arguments: arguments),
            certificateDERBase64: Self.value("ASK_ERNEST_IMAP_HARNESS_CERT_DER_BASE64", argument: "ask-ernest-imap-harness-cert-der-base64", in: environment, arguments: arguments),
            certificateDERPath: Self.value("ASK_ERNEST_IMAP_HARNESS_CERT_DER_PATH", argument: "ask-ernest-imap-harness-cert-der-path", in: environment, arguments: arguments)
        )
    }

    func tlsConfiguration() -> IMAPTLSConfiguration? {
        guard isEnabled,
              let certificateDER else {
            return nil
        }

        return .allowPinnedCertificateForLocalHarness(certificateDER)
    }

    func manualEntryForm() -> IMAPConnectionForm? {
        guard isEnabled,
              let emailAddress,
              let host,
              let portText = port,
              let port = Int(portText),
              let username,
              let password else {
            return nil
        }

        return IMAPConnectionForm(
            emailAddress: emailAddress,
            incomingServer: host,
            port: port,
            username: username,
            password: SecretValue(password)
        )
    }

    private var certificateDER: Data? {
        if let certificateDERBase64,
           certificateDERBase64.isEmpty == false,
           let certificateDER = Data(base64Encoded: certificateDERBase64) {
            return certificateDER
        }

        guard let certificateDERPath,
              certificateDERPath.isEmpty == false else {
            return nil
        }

        return try? Data(contentsOf: URL(fileURLWithPath: certificateDERPath))
    }

    private static func value(
        _ key: String,
        argument: String,
        in environment: [String: String],
        arguments: [String]
    ) -> String? {
        argumentValue(argument, in: arguments)
            ?? environment[key]
            ?? environment["SIMCTL_CHILD_\(key)"]
    }

    private static func argumentValue(_ key: String, in arguments: [String]) -> String? {
        let prefix = "--\(key)="
        if let inline = arguments.first(where: { $0.hasPrefix(prefix) }) {
            return String(inline.dropFirst(prefix.count))
        }

        guard let index = arguments.firstIndex(of: "--\(key)"),
              arguments.indices.contains(arguments.index(after: index)) else {
            return nil
        }

        return arguments[arguments.index(after: index)]
    }
}
#endif

private struct PlaceholderRouteView: View {
    let title: String
    let message: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.title)
                .fontWeight(.semibold)
                .accessibilityAddTraits(.isHeader)

            Text(message)
                .font(.body)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: 520, alignment: .leading)
    }
}
