import XCTest
import SwiftData
import SwiftUI

#if canImport(AskErnest)
@testable import AskErnest
#elseif canImport(AskErnestMac)
@testable import AskErnestMac
#endif

@MainActor
final class StarterAgentSetupFlowTests: XCTestCase {
    func testDefaultStarterSuggestionsAreSmallUsefulAndAcceptFirstCustomizeLater() {
        let flow = StarterAgentSetupFlow(repository: RecordingAgentConfigurationRepository())

        XCTAssertEqual(flow.suggestions.map(\.displayName), ["For Me", "Purchases", "To Do", "Marketing"])
        XCTAssertEqual(flow.acceptFirstCustomizeLaterCopy, "Accept these now, customize later.")
        XCTAssertTrue(flow.userFacingMessage.contains("customize every agent later"))
        XCTAssertEqual(flow.suggestions.count, 4)
    }

    func testAcceptSuggestedSetupPersistsDefaultAgentConfigurationAndCompletes() {
        let repository = RecordingAgentConfigurationRepository()
        let createdAt = Date(timeIntervalSince1970: 1_714_000_000)
        var flow = StarterAgentSetupFlow(
            repository: repository,
            now: { createdAt }
        )

        flow.acceptSuggestedSetup()

        let savedConfiguration = repository.savedConfigurations.single
        XCTAssertEqual(savedConfiguration?.configurations.map(\.templateID), [.forMe, .purchases, .toDo, .marketing])
        XCTAssertEqual(savedConfiguration?.configurations.map(\.isEnabled), [true, true, true, true])
        XCTAssertEqual(savedConfiguration?.configurations.first?.allowedActions, [.categorize, .surfacePriority])
        XCTAssertEqual(savedConfiguration?.configurations.first?.createdAt, createdAt)
        XCTAssertEqual(flow.state, .completed(savedConfiguration!))
        XCTAssertTrue(flow.state.hasFinishedSetupStep)
    }

    func testSwiftDataAgentConfigurationRepositoryLoadsStarterConfigurationForLaterCustomization() throws {
        let container = try AskErnestModelContainerFactory.makeInMemoryContainer()
        let repository = SwiftDataAgentConfigurationRepository(modelContext: ModelContext(container))
        let configuration = StarterAgentCatalog.makeDefaultConfiguration(
            createdAt: Date(timeIntervalSince1970: 1_714_000_000)
        )

        try repository.saveStarterConfiguration(configuration)

        let loadedConfiguration = try repository.loadStarterConfiguration()
        XCTAssertEqual(loadedConfiguration, configuration)
    }

    func testStarterSetupFailureShowsRecoveryAndRetryCanComplete() {
        let repository = FailingOnceAgentConfigurationRepository()
        var flow = StarterAgentSetupFlow(repository: repository)

        flow.acceptSuggestedSetup()

        XCTAssertEqual(flow.state, .failed(.persistenceUnavailable))
        XCTAssertTrue(flow.userFacingMessage.contains("retry"))
        XCTAssertTrue(flow.userFacingMessage.contains("continue without agents"))
        XCTAssertFalse(flow.state.hasFinishedSetupStep)

        flow.acceptSuggestedSetup()

        XCTAssertEqual(repository.savedConfigurations.count, 1)
        XCTAssertTrue(flow.state.hasFinishedSetupStep)
    }

    func testFailureAllowsSafeContinuationWithoutSavingAgents() {
        let repository = AlwaysFailingAgentConfigurationRepository()
        var flow = StarterAgentSetupFlow(repository: repository)

        flow.acceptSuggestedSetup()
        flow.continueSafelyWithoutAgents()

        XCTAssertEqual(repository.saveAttempts, 1)
        XCTAssertEqual(flow.state, .continuedWithoutAgents)
        XCTAssertTrue(flow.state.hasFinishedSetupStep)
        XCTAssertEqual(flow.userFacingMessage, "Continuing without starter agents. You can set them up later.")
    }

    func testStarterAgentSetupPresentationAvoidsDeepConfigurationControlsAndKeepsAccessibleActions() {
        let flow = StarterAgentSetupFlow(repository: RecordingAgentConfigurationRepository())
        let presentation = StarterAgentSetupPresentation(flow: flow)

        XCTAssertEqual(presentation.title, "Suggested starter agents")
        XCTAssertEqual(presentation.acceptFirstCustomizeLaterCopy, "Accept these now, customize later.")
        XCTAssertEqual(presentation.primaryButtonLabel, "Accept starter setup")
        XCTAssertEqual(presentation.primaryButtonAccessibilityLabel, "Accept suggested starter agents")
        XCTAssertEqual(presentation.suggestionRows.map(\.title), ["For Me", "Purchases", "To Do", "Marketing"])
        XCTAssertFalse(presentation.showsSafeContinuation)

        let sourceURL = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appending(path: "Features/Onboarding/OnboardingEntryView.swift")
        let source = try! String(contentsOf: sourceURL, encoding: .utf8)
        XCTAssertTrue(source.contains("StarterAgentSetupView"))
        XCTAssertTrue(source.contains(".accessibilityLabel(\"\\(row.title). \\(row.purpose)\""))
        XCTAssertFalse(source.contains("Toggle("))
        XCTAssertFalse(source.contains("Stepper("))
        XCTAssertFalse(source.contains("Slider("))
    }
}

private final class RecordingAgentConfigurationRepository: AgentConfigurationRepository {
    let usesAgentConfigurationBoundary = true
    private(set) var savedConfigurations: [StarterAgentConfiguration] = []

    func saveStarterConfiguration(_ configuration: StarterAgentConfiguration) throws {
        savedConfigurations.append(configuration)
    }

    func loadStarterConfiguration() throws -> StarterAgentConfiguration? {
        savedConfigurations.last
    }
}

private final class FailingOnceAgentConfigurationRepository: AgentConfigurationRepository {
    let usesAgentConfigurationBoundary = true
    private(set) var savedConfigurations: [StarterAgentConfiguration] = []
    private var shouldFail = true

    func saveStarterConfiguration(_ configuration: StarterAgentConfiguration) throws {
        if shouldFail {
            shouldFail = false
            throw StarterAgentSetupFailure.persistenceUnavailable
        }
        savedConfigurations.append(configuration)
    }

    func loadStarterConfiguration() throws -> StarterAgentConfiguration? {
        savedConfigurations.last
    }
}

private final class AlwaysFailingAgentConfigurationRepository: AgentConfigurationRepository {
    let usesAgentConfigurationBoundary = true
    private(set) var saveAttempts = 0

    func saveStarterConfiguration(_ configuration: StarterAgentConfiguration) throws {
        saveAttempts += 1
        throw StarterAgentSetupFailure.persistenceUnavailable
    }

    func loadStarterConfiguration() throws -> StarterAgentConfiguration? {
        nil
    }
}

private extension Array {
    var single: Element? {
        count == 1 ? first : nil
    }
}
