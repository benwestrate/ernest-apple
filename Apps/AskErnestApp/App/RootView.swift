import SwiftUI

struct RootView: View {
    private let configuration: AppShellConfiguration
    private let platform: AppPlatform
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
    }

    private var phoneShell: some View {
        NavigationStack {
            OnboardingEntryView(configuration: configuration)
                .navigationTitle(configuration.productName)
        }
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
            OnboardingEntryView(configuration: configuration)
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
}

private struct OnboardingEntryView: View {
    let configuration: AppShellConfiguration

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(configuration.productName)
                .font(.largeTitle)
                .fontWeight(.semibold)
                .accessibilityAddTraits(.isHeader)

            Text("Your calm email workspace starts here.")
                .font(.body)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: 520, alignment: .leading)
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
