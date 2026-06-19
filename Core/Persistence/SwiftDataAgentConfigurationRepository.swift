import Foundation
import SwiftData

@MainActor
struct SwiftDataAgentConfigurationRepository: @preconcurrency AgentConfigurationRepository {
    let usesAgentConfigurationBoundary = true
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func saveStarterConfiguration(_ configuration: StarterAgentConfiguration) throws {
        let transactionContext = ModelContext(modelContext.container)
        for agentConfiguration in configuration.configurations {
            let id = agentConfiguration.id
            let descriptor = FetchDescriptor<PersistedAgentConfiguration>(
                predicate: #Predicate { persistedConfiguration in
                    persistedConfiguration.id == id
                }
            )

            if let existing = try transactionContext.fetch(descriptor).first {
                try existing.apply(agentConfiguration)
            } else {
                transactionContext.insert(PersistedAgentConfiguration(configuration: agentConfiguration))
            }
        }

        do {
            try transactionContext.save()
        } catch {
            transactionContext.rollback()
            throw error
        }
    }

    func loadStarterConfiguration() throws -> StarterAgentConfiguration? {
        let transactionContext = ModelContext(modelContext.container)
        let descriptor = FetchDescriptor<PersistedAgentConfiguration>(
            sortBy: [SortDescriptor(\.createdAt), SortDescriptor(\.id)]
        )
        let configurations = try transactionContext.fetch(descriptor)
            .compactMap { persistedConfiguration in
                try persistedConfiguration.domainConfiguration()
            }
            .filter { configuration in
                configuration.id.hasPrefix("starter.")
            }

        guard configurations.isEmpty == false else {
            return nil
        }

        return StarterAgentConfiguration(
            configurations: configurations.sorted { lhs, rhs in
                Self.catalogSortIndex(for: lhs.templateID) < Self.catalogSortIndex(for: rhs.templateID)
            }
        )
    }

    private static func catalogSortIndex(for templateID: PredefinedAgentTemplateID) -> Int {
        PredefinedAgentTemplateID.allCases.firstIndex(of: templateID) ?? Int.max
    }
}
