import XCTest

final class AskErnestFirstInboxUITests: XCTestCase {
    private var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
    }

    func testCompletedOnboardingShowsPopulatedTriageAndGlobalTabs() {
        launch(scenario: "completed-onboarding-populated")

        XCTAssertTrue(app.navigationBars["Triage"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.tabBars.buttons["Triage"].exists)
        XCTAssertTrue(app.tabBars.buttons["Search"].exists)
        XCTAssertTrue(app.tabBars.buttons["Compose"].exists)

        let priorityRow = app.descendants(matching: .any)["triage.category.yourName"]
        XCTAssertTrue(priorityRow.waitForExistence(timeout: 5))
        XCTAssertTrue(priorityRow.label.contains("Your Name, Priority, 4 messages"))
        XCTAssertTrue(priorityRow.label.contains("Alex: Launch approval"))
        XCTAssertFalse(priorityRow.label.contains("Taylor: Older update"))
        XCTAssertGreaterThanOrEqual(priorityRow.frame.height, 44)

        let reviewRow = app.descendants(matching: .any)["triage.category.review"]
        XCTAssertTrue(reviewRow.exists)
        XCTAssertTrue(reviewRow.label.contains("Review, 2 messages, Preview unavailable"))

        app.tabBars.buttons["Search"].tap()
        XCTAssertTrue(
            app.staticTexts["Search is not available yet. Your triaged inbox remains ready when you return."]
                .waitForExistence(timeout: 2)
        )

        app.tabBars.buttons["Compose"].tap()
        XCTAssertTrue(
            app.staticTexts["Compose is not available yet. No message will be sent without your action."]
                .waitForExistence(timeout: 2)
        )
    }

    func testCompletedOnboardingShowsCalmEmptyStateAndAllCategories() {
        launch(scenario: "completed-onboarding-empty")

        XCTAssertTrue(
            app.staticTexts["Your triaged inbox is ready. New messages will appear here after they’re prepared."]
                .waitForExistence(timeout: 5)
        )

        let categoryIdentifiers = [
            "yourName",
            "toRespond",
            "review",
            "responded",
            "waitingOn",
            "receiptsFinancials",
            "newsletters"
        ]
        for identifier in categoryIdentifiers {
            let category = app.descendants(matching: .any)["triage.category.\(identifier)"]
            if category.exists == false {
                app.swipeUp()
            }
            XCTAssertTrue(category.waitForExistence(timeout: 2))
        }
    }

    private func launch(scenario: String) {
        app.launchArguments = ["--ask-ernest-ui-test-scenario=\(scenario)"]
        app.launch()
    }
}
