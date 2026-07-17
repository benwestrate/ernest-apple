import Foundation

struct AppShellConfiguration: Equatable {
    let productName: String
    let initialRoute: AppRoute
    let reservedRoutes: Set<AppRoute>
    let accessibilityLabel: String
    let allowsMotionDependentNavigation: Bool

    static let initial = AppShellConfiguration(
        productName: "Ask Ernest",
        initialRoute: .onboarding,
        reservedRoutes: [.triage, .search, .compose, .macWorkspace],
        accessibilityLabel: "Ask Ernest app shell",
        allowsMotionDependentNavigation: false
    )
}
