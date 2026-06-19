import Foundation

enum PredefinedAgentTemplateID: String, Codable, CaseIterable, Equatable, Sendable {
    case forMe
    case purchases
    case toDo
    case marketing
}

enum AgentAllowedAction: String, Codable, CaseIterable, Equatable, Sendable {
    case categorize
    case surfacePriority
    case extractTasks
    case summarize
}

struct PredefinedAgentTemplate: Equatable, Identifiable, Sendable {
    let id: PredefinedAgentTemplateID
    let displayName: String
    let purpose: String
    let defaultAllowedActions: [AgentAllowedAction]
}

struct AgentConfiguration: Equatable, Identifiable, Sendable {
    let id: String
    let templateID: PredefinedAgentTemplateID
    let displayName: String
    let isEnabled: Bool
    let allowedActions: [AgentAllowedAction]
    let createdAt: Date
}

struct StarterAgentConfiguration: Equatable, Sendable {
    let configurations: [AgentConfiguration]
}

enum StarterAgentCatalog {
    static let defaultSuggestions: [PredefinedAgentTemplate] = [
        PredefinedAgentTemplate(
            id: .forMe,
            displayName: "For Me",
            purpose: "Surfaces mail that needs your direct attention first.",
            defaultAllowedActions: [.categorize, .surfacePriority]
        ),
        PredefinedAgentTemplate(
            id: .purchases,
            displayName: "Purchases",
            purpose: "Groups receipts, orders, and financial confirmations.",
            defaultAllowedActions: [.categorize, .summarize]
        ),
        PredefinedAgentTemplate(
            id: .toDo,
            displayName: "To Do",
            purpose: "Finds messages that look like tasks or follow-ups.",
            defaultAllowedActions: [.categorize, .extractTasks]
        ),
        PredefinedAgentTemplate(
            id: .marketing,
            displayName: "Marketing",
            purpose: "Keeps newsletters and promotional mail out of the way.",
            defaultAllowedActions: [.categorize]
        )
    ]

    static func makeDefaultConfiguration(
        from templates: [PredefinedAgentTemplate] = defaultSuggestions,
        createdAt: Date = Date()
    ) -> StarterAgentConfiguration {
        StarterAgentConfiguration(
            configurations: templates.map { template in
                AgentConfiguration(
                    id: "starter.\(template.id.rawValue)",
                    templateID: template.id,
                    displayName: template.displayName,
                    isEnabled: true,
                    allowedActions: template.defaultAllowedActions,
                    createdAt: createdAt
                )
            }
        )
    }
}

protocol AgentConfigurationRepository {
    var usesAgentConfigurationBoundary: Bool { get }
    func saveStarterConfiguration(_ configuration: StarterAgentConfiguration) throws
    func loadStarterConfiguration() throws -> StarterAgentConfiguration?
}

enum StarterAgentSetupFailure: Equatable, Error, Sendable {
    case persistenceUnavailable

    var userFacingMessage: String {
        switch self {
        case .persistenceUnavailable:
            return "Ask Ernest could not save the starter agents. You can retry, or continue without agents and set them up later."
        }
    }

    var recoveryActionLabel: String {
        switch self {
        case .persistenceUnavailable:
            return "Retry starter setup"
        }
    }

    var safeContinuationLabel: String {
        switch self {
        case .persistenceUnavailable:
            return "Continue without agents"
        }
    }
}

enum StarterAgentSetupState: Equatable, Sendable {
    case ready
    case saving
    case completed(StarterAgentConfiguration)
    case failed(StarterAgentSetupFailure)
    case continuedWithoutAgents

    var hasFinishedSetupStep: Bool {
        switch self {
        case .completed, .continuedWithoutAgents:
            return true
        case .ready, .saving, .failed:
            return false
        }
    }
}

struct StarterAgentSetupFlow {
    private let repository: AgentConfigurationRepository
    private let now: () -> Date

    let suggestions: [PredefinedAgentTemplate]
    private(set) var state: StarterAgentSetupState = .ready

    init(
        repository: AgentConfigurationRepository,
        suggestions: [PredefinedAgentTemplate] = StarterAgentCatalog.defaultSuggestions,
        now: @escaping () -> Date = Date.init
    ) {
        self.repository = repository
        self.suggestions = suggestions
        self.now = now
    }

    var acceptFirstCustomizeLaterCopy: String {
        "Accept these now, customize later."
    }

    var userFacingMessage: String {
        switch state {
        case .ready:
            return "Start with a useful default setup. You can customize every agent later."
        case .saving:
            return "Saving starter agents..."
        case .completed:
            return "Starter agents are ready."
        case .failed(let failure):
            return failure.userFacingMessage
        case .continuedWithoutAgents:
            return "Continuing without starter agents. You can set them up later."
        }
    }

    mutating func acceptSuggestedSetup() {
        state = .saving
        let configuration = StarterAgentCatalog.makeDefaultConfiguration(
            from: suggestions,
            createdAt: now()
        )

        do {
            try repository.saveStarterConfiguration(configuration)
            state = .completed(configuration)
        } catch {
            state = .failed(.persistenceUnavailable)
        }
    }

    mutating func continueSafelyWithoutAgents() {
        state = .continuedWithoutAgents
    }
}

struct AgentConfigurationRepositoryContractPlaceholder: AgentConfigurationRepository {
    let usesAgentConfigurationBoundary = true

    func saveStarterConfiguration(_ configuration: StarterAgentConfiguration) throws {
        _ = configuration
    }

    func loadStarterConfiguration() throws -> StarterAgentConfiguration? {
        nil
    }
}
