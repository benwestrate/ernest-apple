import Foundation
import SwiftData

@MainActor
struct SwiftDataSecretCleanupScheduler: @preconcurrency SecretCleanupScheduling, @preconcurrency SecretCleanupProcessing {
    private let modelContext: ModelContext
    private let now: () -> Date

    init(modelContext: ModelContext, now: @escaping () -> Date = Date.init) {
        self.modelContext = modelContext
        self.now = now
    }

    func schedule(_ reference: StoredSecretReference) throws {
        let identifier = reference.identifier
        let transactionContext = ModelContext(modelContext.container)
        let descriptor = FetchDescriptor<PersistedSecretCleanupReference>(
            predicate: #Predicate { persistedReference in
                persistedReference.referenceIdentifier == identifier
            }
        )

        let createdAt = now()
        if let existing = try transactionContext.fetch(descriptor).first {
            existing.createdAt = now()
        } else {
            transactionContext.insert(
                PersistedSecretCleanupReference(
                    referenceIdentifier: identifier,
                    createdAt: createdAt
                )
            )
        }

        do {
            try transactionContext.save()
        } catch {
            transactionContext.rollback()
            if let existing = try transactionContext.fetch(descriptor).first {
                existing.createdAt = createdAt
                try transactionContext.save()
            } else {
                throw error
            }
        }
    }

    func cancel(_ reference: StoredSecretReference) throws {
        let identifier = reference.identifier
        let transactionContext = ModelContext(modelContext.container)
        let descriptor = FetchDescriptor<PersistedSecretCleanupReference>(
            predicate: #Predicate { persistedReference in
                persistedReference.referenceIdentifier == identifier
            }
        )
        for persistedReference in try transactionContext.fetch(descriptor) {
            transactionContext.delete(persistedReference)
        }
        try transactionContext.save()
    }

    func processPendingCleanup(using secretStore: SecureSecretStoring) throws {
        let transactionContext = ModelContext(modelContext.container)
        let descriptor = FetchDescriptor<PersistedSecretCleanupReference>()
        let references = try transactionContext.fetch(descriptor)
        let activeSecretReferences = try activeSecretReferenceIdentifiers(in: transactionContext)

        for persistedReference in references {
            if activeSecretReferences.contains(persistedReference.referenceIdentifier) {
                transactionContext.delete(persistedReference)
                continue
            }
            do {
                try secretStore.delete(
                    StoredSecretReference(identifier: persistedReference.referenceIdentifier)
                )
                transactionContext.delete(persistedReference)
            } catch SecureSecretStoreError.invalidReference {
                transactionContext.delete(persistedReference)
            } catch {
                continue
            }
        }

        try transactionContext.save()
    }

    private func activeSecretReferenceIdentifiers(in context: ModelContext) throws -> Set<String> {
        let accounts = try context.fetch(FetchDescriptor<PersistedMailAccount>())
        return Set(accounts.map(\.secretReferenceIdentifier).filter { $0.isEmpty == false })
    }
}
