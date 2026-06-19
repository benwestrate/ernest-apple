import Foundation
import SwiftData

enum AskErnestModelContainerFactory {
    static let modelTypes: [any PersistentModel.Type] = [
        PersistedMailAccount.self,
        PersistedMailMessageRecord.self,
        PersistedAuditEvent.self,
        PersistedSecretCleanupReference.self,
        PersistedAgentConfiguration.self
    ]

    @MainActor
    static let productionContainer: ModelContainer = {
        do {
            return try makeContainer()
        } catch {
            fatalError("Unable to create Ask Ernest model container: \(error)")
        }
    }()

    @MainActor
    static func makeInMemoryContainer() throws -> ModelContainer {
        try makeContainer(isStoredInMemoryOnly: true)
    }

    @MainActor
    static func makeContainer(
        isStoredInMemoryOnly: Bool = false,
        secureStorageBoundary: SecureStorageBoundary = .localFirstDefault,
        privacyPolicy: PersistencePrivacyPolicy = .localFirstEncryptedMail
    ) throws -> ModelContainer {
        precondition(secureStorageBoundary.permitsPlaintextMailStorage == false)
        precondition(privacyPolicy.requiresEncryptedMailPayloads)
        precondition(privacyPolicy.storesRawMailContent == false)
        precondition(privacyPolicy.storesProviderSecrets == false)

        let schema = Schema(modelTypes)
        let configuration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: isStoredInMemoryOnly
        )

        return try ModelContainer(for: schema, configurations: [configuration])
    }
}
