import Foundation
import SwiftData

@MainActor
struct SwiftDataMailAccountRepository: @preconcurrency MailAccountRepository {
    let usesMailDomainModels = true
    private let modelContext: ModelContext
    private let now: () -> Date

    init(modelContext: ModelContext, now: @escaping () -> Date = Date.init) {
        self.modelContext = modelContext
        self.now = now
    }

    func connectedAccountCount() throws -> Int {
        let transactionContext = ModelContext(modelContext.container)
        return try transactionContext.fetch(FetchDescriptor<PersistedMailAccount>()).count
    }

    func save(_ account: ConnectedMailAccount) throws -> MailAccountRepositorySaveResult {
        let transactionContext = ModelContext(modelContext.container)
        let id = account.id.rawValue
        let descriptor = FetchDescriptor<PersistedMailAccount>(
            predicate: #Predicate { persistedAccount in
                persistedAccount.id == id
            }
        )
        let saveResult: MailAccountRepositorySaveResult

        if let existing = try transactionContext.fetch(descriptor).first {
            saveResult = try apply(account, to: existing)
        } else {
            transactionContext.insert(PersistedMailAccount(account: account, createdAt: now()))
            saveResult = .inserted
        }

        do {
            try transactionContext.save()
            return saveResult
        } catch {
            transactionContext.rollback()
            if case nil = saveResult.replacedSecretReference,
               let existing = try transactionContext.fetch(descriptor).first {
                let retryResult = try apply(account, to: existing)
                try transactionContext.save()
                return retryResult
            }
            throw error
        }
    }

    private func apply(
        _ account: ConnectedMailAccount,
        to existing: PersistedMailAccount
    ) throws -> MailAccountRepositorySaveResult {
        let replacedSecretReference = existing.secretReferenceIdentifier.isEmpty
            ? nil
            : StoredSecretReference(identifier: existing.secretReferenceIdentifier)
        existing.providerRawValue = account.provider.rawValue
        existing.displayName = account.displayName
        existing.emailAddress = account.emailAddress
        existing.providerConfigurationData = try PersistedMailAccount.encode(account.providerConfiguration)
        existing.secretReferenceIdentifier = account.secretReference.identifier
        return .updated(replacedSecretReference: replacedSecretReference)
    }
}
