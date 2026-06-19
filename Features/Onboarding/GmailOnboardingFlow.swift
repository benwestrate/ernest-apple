import Foundation

enum OnboardingGmailConnectionState: Equatable {
    case idle
    case authorizing
    case connected(ConnectedMailAccount)
    case failed(ProviderAuthorizationFailure)

    var isRetryable: Bool {
        if case .failed(let failure) = self {
            return failure.isRetryable
        }
        return false
    }
}

struct GmailOnboardingFlow {
    private let authorizationService: ProviderAuthorizationServicing
    private let accountRepository: MailAccountRepository
    private let secretStore: SecureSecretStoring
    private let secretCleanupScheduler: SecretCleanupScheduling
    private let secretCleanupFallbackScheduler: SecretCleanupScheduling

    private(set) var state: OnboardingGmailConnectionState = .idle
    private(set) var connectedAccounts: [ConnectedMailAccount] = []
    private(set) var deferredSecretCleanupReferences: [StoredSecretReference] = []
    private(set) var deferredSecretCleanupSchedulingFailures: [StoredSecretReference] = []

    init(
        authorizationService: ProviderAuthorizationServicing,
        accountRepository: MailAccountRepository,
        secretStore: SecureSecretStoring,
        secretCleanupScheduler: SecretCleanupScheduling = NoopSecretCleanupScheduler(),
        secretCleanupFallbackScheduler: SecretCleanupScheduling = FileBackedSecretCleanupFallback()
    ) {
        self.authorizationService = authorizationService
        self.accountRepository = accountRepository
        self.secretStore = secretStore
        self.secretCleanupScheduler = secretCleanupScheduler
        self.secretCleanupFallbackScheduler = secretCleanupFallbackScheduler
    }

    var authorizationExplanation: String {
        "Google authorization is required before Ask Ernest can connect Gmail."
    }

    var userFacingMessage: String {
        switch state {
        case .idle:
            return ""
        case .authorizing:
            return "Opening Google authorization..."
        case .connected:
            return "Gmail account connected."
        case .failed(let failure):
            return failure.userFacingMessage
        }
    }

    @MainActor
    mutating func authorizeFromUserInterface() async {
        state = .authorizing

        do {
            let authorizationService = authorizationService
            let result = try await authorizationService.authorize(ProviderAuthorizationRequest(provider: .gmail))
            try Task.checkCancellation()

            let secretReference = try secretStore.store(result.credential, for: result.connectedAccount.id)
            do {
                try Task.checkCancellation()
            } catch {
                do {
                    try secretStore.delete(secretReference)
                } catch {
                    do {
                        try deferSecretCleanup(secretReference)
                    } catch {
                        throw ProviderAuthorizationFailure.secureStorageUnavailable
                    }
                }
                throw error
            }

            let securedAccount = result.connectedAccount.replacingSecretReference(secretReference)
            let saveResult: MailAccountRepositorySaveResult
            do {
                saveResult = try accountRepository.save(securedAccount)
            } catch {
                do {
                    try secretStore.delete(secretReference)
                } catch {
                    do {
                        try deferSecretCleanup(secretReference)
                    } catch {
                        throw ProviderAuthorizationFailure.secureStorageUnavailable
                    }
                }
                throw ProviderAuthorizationFailure.accountPersistenceFailed
            }
            cancelDeferredSecretCleanup(secretReference)
            if let replacedSecretReference = saveResult.replacedSecretReference,
               replacedSecretReference != secretReference {
                cleanupReplacedSecretAfterCommit(replacedSecretReference)
            }

            upsertConnectedAccount(securedAccount)
            state = .connected(securedAccount)
        } catch let failure as ProviderAuthorizationFailure {
            state = .failed(failure)
        } catch is CancellationError {
            state = .failed(.cancelled)
        } catch is SecureSecretStoreError {
            state = .failed(.secureStorageUnavailable)
        } catch {
            state = .failed(.authorizationFailed)
        }
    }

    @MainActor
    func processPendingSecretCleanup(using processor: SecretCleanupProcessing) {
        try? processor.processPendingCleanup(using: secretStore)
    }

    private mutating func cleanupReplacedSecret(_ reference: StoredSecretReference) throws {
        do {
            try secretStore.delete(reference)
        } catch {
            try deferSecretCleanup(reference)
        }
    }

    private mutating func cleanupReplacedSecretAfterCommit(_ reference: StoredSecretReference) {
        do {
            try cleanupReplacedSecret(reference)
        } catch {
            if deferredSecretCleanupSchedulingFailures.contains(reference) == false {
                deferredSecretCleanupSchedulingFailures.append(reference)
            }
        }
    }

    private mutating func deferSecretCleanup(_ reference: StoredSecretReference) throws {
        if deferredSecretCleanupReferences.contains(reference) {
            return
        }
        deferredSecretCleanupReferences.append(reference)
        do {
            try secretCleanupScheduler.schedule(reference)
        } catch {
            deferredSecretCleanupSchedulingFailures.append(reference)
            do {
                try secretCleanupFallbackScheduler.schedule(reference)
            } catch {
                try FileBackedSecretCleanupFallback().schedule(reference)
            }
        }
    }

    private mutating func cancelDeferredSecretCleanup(_ reference: StoredSecretReference) {
        try? secretCleanupScheduler.cancel(reference)
        try? secretCleanupFallbackScheduler.cancel(reference)
        deferredSecretCleanupReferences.removeAll { $0 == reference }
        deferredSecretCleanupSchedulingFailures.removeAll { $0 == reference }
    }

    private mutating func upsertConnectedAccount(_ account: ConnectedMailAccount) {
        if let existingIndex = connectedAccounts.firstIndex(where: { $0.id == account.id }) {
            connectedAccounts[existingIndex] = account
        } else {
            connectedAccounts.append(account)
        }
    }
}
