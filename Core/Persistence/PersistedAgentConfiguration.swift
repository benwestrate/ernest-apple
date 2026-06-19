import Foundation
import SwiftData

@Model
final class PersistedAgentConfiguration {
    @Attribute(.unique) var id: String
    var templateRawValue: String
    var displayName: String
    var isEnabled: Bool
    var allowedActionsData: Data
    var createdAt: Date

    init(configuration: AgentConfiguration) {
        self.id = configuration.id
        self.templateRawValue = configuration.templateID.rawValue
        self.displayName = configuration.displayName
        self.isEnabled = configuration.isEnabled
        self.allowedActionsData = try! Self.encode(configuration.allowedActions)
        self.createdAt = configuration.createdAt
    }

    func apply(_ configuration: AgentConfiguration) throws {
        templateRawValue = configuration.templateID.rawValue
        displayName = configuration.displayName
        isEnabled = configuration.isEnabled
        allowedActionsData = try Self.encode(configuration.allowedActions)
        createdAt = configuration.createdAt
    }

    func domainConfiguration() throws -> AgentConfiguration? {
        guard let templateID = PredefinedAgentTemplateID(rawValue: templateRawValue) else {
            return nil
        }

        return AgentConfiguration(
            id: id,
            templateID: templateID,
            displayName: displayName,
            isEnabled: isEnabled,
            allowedActions: try Self.decodeActions(from: allowedActionsData),
            createdAt: createdAt
        )
    }

    static func encode(_ actions: [AgentAllowedAction]) throws -> Data {
        try JSONEncoder().encode(actions)
    }

    static func decodeActions(from data: Data) throws -> [AgentAllowedAction] {
        try JSONDecoder().decode([AgentAllowedAction].self, from: data)
    }
}
