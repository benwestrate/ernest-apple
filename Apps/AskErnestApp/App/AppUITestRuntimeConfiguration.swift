import Foundation

#if DEBUG
struct AppUITestRuntimeConfiguration: Equatable {
    enum Scenario: String, Equatable {
        case completedOnboardingEmpty = "completed-onboarding-empty"
        case completedOnboardingPopulated = "completed-onboarding-populated"
    }

    let scenario: Scenario?

    static func fromArguments(
        _ arguments: [String] = ProcessInfo.processInfo.arguments
    ) -> AppUITestRuntimeConfiguration {
        let prefix = "--ask-ernest-ui-test-scenario="
        let value = arguments
            .first { $0.hasPrefix(prefix) }
            .map { String($0.dropFirst(prefix.count)) }

        return AppUITestRuntimeConfiguration(
            scenario: value.flatMap(Scenario.init(rawValue:))
        )
    }

    var shellConfiguration: AppShellConfiguration {
        guard scenario != nil else {
            return .initial
        }

        return AppShellConfiguration(
            productName: AppShellConfiguration.initial.productName,
            initialRoute: .triage,
            reservedRoutes: AppShellConfiguration.initial.reservedRoutes,
            accessibilityLabel: AppShellConfiguration.initial.accessibilityLabel,
            allowsMotionDependentNavigation: AppShellConfiguration.initial.allowsMotionDependentNavigation
        )
    }

    func makeTriageDashboardDataSource() -> any TriageDashboardDataSource {
        switch scenario {
        case .completedOnboardingPopulated:
            return UITestPopulatedTriageDashboardDataSource()
        case .completedOnboardingEmpty, nil:
            return EmptyTriageDashboardDataSource()
        }
    }
}

private struct UITestPopulatedTriageDashboardDataSource: TriageDashboardDataSource {
    func loadCategorySummaries() async throws -> [TriageCategorySummary] {
        [
            TriageCategorySummary(
                category: .yourName,
                count: 4,
                recentPreviews: [
                    preview(id: "priority-1", sender: "Alex", subject: "Launch approval", receivedAt: 4),
                    preview(id: "priority-2", sender: "Morgan", subject: "Budget question", receivedAt: 3),
                    preview(id: "priority-3", sender: "Sam", subject: "Tomorrow's agenda", receivedAt: 2),
                    preview(id: "priority-4", sender: "Taylor", subject: "Older update", receivedAt: 1)
                ]
            ),
            TriageCategorySummary(
                category: .review,
                count: 2,
                recentPreviews: []
            )
        ]
    }

    private func preview(
        id: String,
        sender: String,
        subject: String,
        receivedAt: TimeInterval
    ) -> TriageMessagePreview {
        TriageMessagePreview(
            id: MailMessageID(id),
            sender: sender,
            subject: subject,
            receivedAt: Date(timeIntervalSince1970: receivedAt)
        )
    }
}
#endif
