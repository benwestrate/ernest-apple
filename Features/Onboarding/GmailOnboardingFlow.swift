import Foundation

enum OnboardingGmailConnectionState: Equatable {
    case idle
    case authorizing
    case blockedByAccountLimit(AccountConnectionLimitPresentation)
    case connected(ConnectedMailAccount)
    case failed(ProviderAuthorizationFailure)

    var isRetryable: Bool {
        if case .failed(let failure) = self {
            return failure.isRetryable
        }
        return false
    }
}

enum OnboardingOutlookConnectionState: Equatable {
    case idle
    case authorizing
    case blockedByAccountLimit(AccountConnectionLimitPresentation)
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
    private let emergencySecretCleanupScheduler: SecretCleanupScheduling
    private let accountLimitPolicy: AccountConnectionLimitPolicy

    private(set) var state: OnboardingGmailConnectionState = .idle
    private(set) var connectedAccounts: [ConnectedMailAccount] = []
    private(set) var deferredSecretCleanupReferences: [StoredSecretReference] = []
    private(set) var deferredSecretCleanupSchedulingFailures: [StoredSecretReference] = []

    init(
        authorizationService: ProviderAuthorizationServicing,
        accountRepository: MailAccountRepository,
        secretStore: SecureSecretStoring,
        secretCleanupScheduler: SecretCleanupScheduling = NoopSecretCleanupScheduler(),
        secretCleanupFallbackScheduler: SecretCleanupScheduling = FileBackedSecretCleanupFallback(),
        emergencySecretCleanupScheduler: SecretCleanupScheduling = FileBackedSecretCleanupFallback(),
        accountLimitPolicy: AccountConnectionLimitPolicy = AccountConnectionLimitPolicy()
    ) {
        self.authorizationService = authorizationService
        self.accountRepository = accountRepository
        self.secretStore = secretStore
        self.secretCleanupScheduler = secretCleanupScheduler
        self.secretCleanupFallbackScheduler = secretCleanupFallbackScheduler
        self.emergencySecretCleanupScheduler = emergencySecretCleanupScheduler
        self.accountLimitPolicy = accountLimitPolicy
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
        case .blockedByAccountLimit(let presentation):
            return presentation.message
        case .connected:
            return "Gmail account connected."
        case .failed(let failure):
            return failure.userFacingMessage
        }
    }

    @MainActor
    mutating func authorizeFromUserInterface() async {
        do {
            guard try applyAccountLimitGate(for: .gmail, allowsKnownReconnect: hasKnownReconnectCandidate(for: .gmail)) else {
                return
            }
        } catch {
            state = .failed(.accountPersistenceFailed)
            return
        }

        state = .authorizing

        do {
            let authorizationService = authorizationService
            let result = try await authorizationService.authorize(ProviderAuthorizationRequest(provider: .gmail))
            try Task.checkCancellation()
            guard result.connectedAccount.provider == .gmail else {
                throw ProviderAuthorizationFailure.authorizationFailed
            }
            guard try applyAccountLimitGate(for: .gmail, reconnectAccountID: result.connectedAccount.id) else {
                return
            }

            let secretReference = try secretStore.store(result.credential, for: result.connectedAccount.id)
            do {
                try secretCleanupFallbackScheduler.schedule(secretReference)
                deferredSecretCleanupReferences.append(secretReference)
            } catch {
                try? secretStore.delete(secretReference)
                throw ProviderAuthorizationFailure.secureStorageUnavailable
            }
            do {
                try Task.checkCancellation()
            } catch {
                do {
                    try secretStore.delete(secretReference)
                    cancelDeferredSecretCleanup(secretReference)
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
                    cancelDeferredSecretCleanup(secretReference)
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
        do {
            try secretCleanupScheduler.schedule(reference)
        } catch {
            do {
                try secretCleanupFallbackScheduler.schedule(reference)
            } catch {
                try emergencySecretCleanupScheduler.schedule(reference)
            }
            deferredSecretCleanupSchedulingFailures.append(reference)
        }
        deferredSecretCleanupReferences.append(reference)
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

    private func hasKnownReconnectCandidate(for provider: MailProvider) -> Bool {
        connectedAccounts.contains { $0.provider == provider }
    }

    private mutating func applyAccountLimitGate(
        for provider: MailProvider,
        allowsKnownReconnect: Bool = false,
        reconnectAccountID: MailAccountID? = nil
    ) throws -> Bool {
        if allowsKnownReconnect {
            return true
        }
        if let reconnectAccountID,
           connectedAccounts.contains(where: { $0.id == reconnectAccountID }) {
            return true
        }

        let decision = accountLimitPolicy.evaluateConnectionRequest(
            provider: provider,
            existingAccountCount: try accountRepository.connectedAccountCount()
        )
        switch decision {
        case .allowed:
            return true
        case .blocked(let presentation):
            state = .blockedByAccountLimit(presentation)
            return false
        }
    }
}

struct OutlookOnboardingFlow {
    private let authorizationService: ProviderAuthorizationServicing
    private let accountRepository: MailAccountRepository
    private let secretStore: SecureSecretStoring
    private let secretCleanupScheduler: SecretCleanupScheduling
    private let secretCleanupFallbackScheduler: SecretCleanupScheduling
    private let accountLimitPolicy: AccountConnectionLimitPolicy

    private(set) var state: OnboardingOutlookConnectionState = .idle
    private(set) var connectedAccounts: [ConnectedMailAccount] = []
    private(set) var deferredSecretCleanupReferences: [StoredSecretReference] = []
    private(set) var deferredSecretCleanupSchedulingFailures: [StoredSecretReference] = []

    init(
        authorizationService: ProviderAuthorizationServicing,
        accountRepository: MailAccountRepository,
        secretStore: SecureSecretStoring,
        secretCleanupScheduler: SecretCleanupScheduling = NoopSecretCleanupScheduler(),
        secretCleanupFallbackScheduler: SecretCleanupScheduling = FileBackedSecretCleanupFallback(),
        accountLimitPolicy: AccountConnectionLimitPolicy = AccountConnectionLimitPolicy()
    ) {
        self.authorizationService = authorizationService
        self.accountRepository = accountRepository
        self.secretStore = secretStore
        self.secretCleanupScheduler = secretCleanupScheduler
        self.secretCleanupFallbackScheduler = secretCleanupFallbackScheduler
        self.accountLimitPolicy = accountLimitPolicy
    }

    var authorizationExplanation: String {
        "Microsoft authorization is required before Ask Ernest can connect Outlook."
    }

    var userFacingMessage: String {
        switch state {
        case .idle:
            return ""
        case .authorizing:
            return "Opening Microsoft authorization..."
        case .blockedByAccountLimit(let presentation):
            return presentation.message
        case .connected:
            return "Outlook account connected."
        case .failed(let failure):
            return failure.userFacingMessage(for: .outlook)
        }
    }

    @MainActor
    mutating func authorizeFromUserInterface() async {
        do {
            guard try applyAccountLimitGate(for: .outlook, allowsKnownReconnect: hasKnownReconnectCandidate(for: .outlook)) else {
                return
            }
        } catch {
            state = .failed(.accountPersistenceFailed)
            return
        }

        state = .authorizing

        do {
            let authorizationService = authorizationService
            let result = try await authorizationService.authorize(ProviderAuthorizationRequest(provider: .outlook))
            try Task.checkCancellation()
            guard try applyAccountLimitGate(for: .outlook, reconnectAccountID: result.connectedAccount.id) else {
                return
            }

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

    private func hasKnownReconnectCandidate(for provider: MailProvider) -> Bool {
        connectedAccounts.contains { $0.provider == provider }
    }

    private mutating func applyAccountLimitGate(
        for provider: MailProvider,
        allowsKnownReconnect: Bool = false,
        reconnectAccountID: MailAccountID? = nil
    ) throws -> Bool {
        if allowsKnownReconnect {
            return true
        }
        if let reconnectAccountID,
           connectedAccounts.contains(where: { $0.id == reconnectAccountID }) {
            return true
        }

        let decision = accountLimitPolicy.evaluateConnectionRequest(
            provider: provider,
            existingAccountCount: try accountRepository.connectedAccountCount()
        )
        switch decision {
        case .allowed:
            return true
        case .blocked(let presentation):
            state = .blockedByAccountLimit(presentation)
            return false
        }
    }
}
