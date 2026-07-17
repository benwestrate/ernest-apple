import Foundation

struct AppNavigationState: Equatable {
    var selectedRoute: AppRoute

    init(initialRoute: AppRoute) {
        selectedRoute = initialRoute
    }

    var isOnboarding: Bool {
        selectedRoute == .onboarding
    }

    mutating func completeOnboarding() {
        selectedRoute = .triage
    }

    mutating func restoreOnboardingCompletionIfNeeded(hasPersistedAccount: Bool) {
        guard isOnboarding, hasPersistedAccount else {
            return
        }

        completeOnboarding()
    }
}
