import SwiftUI
import SwiftData

struct RootView: View {
    private let configuration: AppShellConfiguration
    private let platform: AppPlatform
    @Environment(\.modelContext) private var modelContext
    @State private var selectedRoute: AppRoute

    init(
        configuration: AppShellConfiguration = .initial,
        platform: AppPlatform = .current
    ) {
        self.configuration = configuration
        self.platform = platform
        _selectedRoute = State(initialValue: configuration.initialRoute)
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
            processPendingSecretCleanup()
        }
    }

    private var phoneShell: some View {
        NavigationStack {
            phoneOnboardingContent
        }
    }

    @ViewBuilder
    private var phoneOnboardingContent: some View {
        let content = OnboardingEntryView(
            productName: configuration.productName,
            makeAccountConnectionService: makeAccountConnectionService,
            makeProviderAuthorizationService: makeProviderAuthorizationService
        )
            .navigationTitle(configuration.productName)

        #if os(iOS)
        content
            .navigationBarTitleDisplayMode(.inline)
        #else
        content
        #endif
    }

    private var macShell: some View {
        NavigationSplitView {
            List {
                routeButton(configuration.productName, systemImage: "tray.full", route: .onboarding)
                routeButton("Triage", systemImage: "checklist", route: .triage)
                routeButton("Workspace", systemImage: "rectangle.split.3x1", route: .macWorkspace)
            }
            .navigationTitle(configuration.productName)
        } detail: {
            routeContent(for: selectedRoute)
        }
    }

    private func routeButton(_ title: String, systemImage: String, route: AppRoute) -> some View {
        Button {
            selectedRoute = route
        } label: {
            Label(title, systemImage: systemImage)
        }
    }

    @ViewBuilder
    private func routeContent(for route: AppRoute) -> some View {
        switch route {
        case .onboarding:
            OnboardingEntryView(
                productName: configuration.productName,
                makeAccountConnectionService: makeAccountConnectionService,
                makeProviderAuthorizationService: makeProviderAuthorizationService
            )
        case .triage:
            PlaceholderRouteView(
                title: "Triage",
                message: "Your priority inbox will appear here."
            )
        case .macWorkspace:
            PlaceholderRouteView(
                title: "Workspace",
                message: "Your Mac email workspace will appear here."
            )
        }
    }

    private func makeAccountConnectionService() -> MailAccountConnectionServicing {
        IMAPAccountConnectionService()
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
