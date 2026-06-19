import Foundation

struct IMAPConnectionForm: Equatable {
    var emailAddress: String
    var incomingServer: String
    var port: Int
    var username: String
    var password: SecretValue

    static let empty = IMAPConnectionForm(
        emailAddress: "",
        incomingServer: "",
        port: 993,
        username: "",
        password: SecretValue("")
    )

    var safeRetryCopy: IMAPConnectionForm {
        IMAPConnectionForm(
            emailAddress: emailAddress,
            incomingServer: incomingServer,
            port: port,
            username: username,
            password: SecretValue("")
        )
    }

    var normalized: IMAPConnectionForm {
        IMAPConnectionForm(
            emailAddress: emailAddress.trimmingCharacters(in: .whitespacesAndNewlines),
            incomingServer: incomingServer.trimmingCharacters(in: .whitespacesAndNewlines),
            port: port,
            username: username.trimmingCharacters(in: .whitespacesAndNewlines),
            password: password
        )
    }
}

enum OnboardingIMAPConnectionState: Equatable {
    case idle
    case connecting
    case blockedByAccountLimit(AccountConnectionLimitPresentation)
    case connected(ConnectedMailAccount)
    case failed(AccountConnectionFailure)

    var isRetryable: Bool {
        if case .failed(let failure) = self {
            return failure.isRetryable
        }
        return false
    }
}

struct IMAPOnboardingFlow {
    private let accountConnectionService: MailAccountConnectionServicing
    private let accountRepository: MailAccountRepository
    private let secretStore: SecureSecretStoring
    private let secretCleanupScheduler: SecretCleanupScheduling
    private let secretCleanupFallbackScheduler: SecretCleanupScheduling
    private let accountLimitPolicy: AccountConnectionLimitPolicy

    private(set) var form: IMAPConnectionForm = .empty
    private(set) var state: OnboardingIMAPConnectionState = .idle
    private(set) var connectedAccounts: [ConnectedMailAccount] = []
    private(set) var deferredSecretCleanupReferences: [StoredSecretReference] = []
    private(set) var deferredSecretCleanupSchedulingFailures: [StoredSecretReference] = []

    init(
        accountConnectionService: MailAccountConnectionServicing,
        accountRepository: MailAccountRepository,
        secretStore: SecureSecretStoring,
        secretCleanupScheduler: SecretCleanupScheduling = NoopSecretCleanupScheduler(),
        secretCleanupFallbackScheduler: SecretCleanupScheduling = FileBackedSecretCleanupFallback(),
        accountLimitPolicy: AccountConnectionLimitPolicy = AccountConnectionLimitPolicy()
    ) {
        self.accountConnectionService = accountConnectionService
        self.accountRepository = accountRepository
        self.secretStore = secretStore
        self.secretCleanupScheduler = secretCleanupScheduler
        self.secretCleanupFallbackScheduler = secretCleanupFallbackScheduler
        self.accountLimitPolicy = accountLimitPolicy
    }

    var userFacingMessage: String {
        switch state {
        case .idle:
            return ""
        case .connecting:
            return "Connecting IMAP account..."
        case .blockedByAccountLimit(let presentation):
            return presentation.message
        case .connected:
            return "IMAP account connected."
        case .failed(let failure):
            return failure.userFacingMessage
        }
    }

    mutating func submit(form submittedForm: IMAPConnectionForm) {
        let normalizedForm = submittedForm.normalized
        form = normalizedForm

        do {
            guard try applyAccountLimitGate(
                for: .imap,
                normalizedForm: normalizedForm,
                allowsKnownReconnect: hasKnownReconnectCandidate(for: .imap, emailAddress: normalizedForm.emailAddress)
            ) else {
                return
            }
        } catch {
            state = .failed(.accountPersistenceFailed)
            form = normalizedForm.safeRetryCopy
            return
        }

        let missingFields = Self.missingRequiredFields(in: normalizedForm)
        guard missingFields.isEmpty else {
            state = .failed(.validation(missingFields: missingFields))
            form = normalizedForm.safeRetryCopy
            return
        }

        state = .connecting

        do {
            let request = AccountConnectionRequest(
                provider: .imap,
                emailAddress: normalizedForm.emailAddress,
                incomingServer: normalizedForm.incomingServer,
                port: normalizedForm.port,
                username: normalizedForm.username,
                password: normalizedForm.password
            )
            let connectedAccount = try accountConnectionService.connect(request)
            let secretReference = try secretStore.store(normalizedForm.password, for: connectedAccount.id)
            do {
                try deferSecretCleanup(secretReference)
            } catch {
                try? secretStore.delete(secretReference)
                throw AccountConnectionFailure.secureStorageUnavailable
            }
            let securedAccount = connectedAccount.replacingSecretReference(secretReference)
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
                        throw AccountConnectionFailure.secureStorageUnavailable
                    }
                }
                throw AccountConnectionFailure.accountPersistenceFailed
            }
            cancelDeferredSecretCleanup(secretReference)
            if let replacedSecretReference = saveResult.replacedSecretReference,
               replacedSecretReference != secretReference {
                cleanupReplacedSecretAfterCommit(replacedSecretReference)
            }
            upsertConnectedAccount(securedAccount)
            state = .connected(securedAccount)
            form = normalizedForm.safeRetryCopy
        } catch let failure as AccountConnectionFailure {
            state = .failed(failure)
            form = normalizedForm.safeRetryCopy
        } catch is CancellationError {
            state = .idle
            form = normalizedForm.safeRetryCopy
        } catch is SecureSecretStoreError {
            state = .failed(.secureStorageUnavailable)
            form = normalizedForm.safeRetryCopy
        } catch {
            state = .failed(.connectionFailed)
            form = normalizedForm.safeRetryCopy
        }
    }

    @MainActor
    mutating func submitFromUserInterface(form submittedForm: IMAPConnectionForm) async {
        let normalizedForm = submittedForm.normalized
        form = normalizedForm

        do {
            guard try applyAccountLimitGate(
                for: .imap,
                normalizedForm: normalizedForm,
                allowsKnownReconnect: hasKnownReconnectCandidate(for: .imap, emailAddress: normalizedForm.emailAddress)
            ) else {
                return
            }
        } catch {
            state = .failed(.accountPersistenceFailed)
            form = normalizedForm.safeRetryCopy
            return
        }

        let missingFields = Self.missingRequiredFields(in: normalizedForm)
        guard missingFields.isEmpty else {
            state = .failed(.validation(missingFields: missingFields))
            form = normalizedForm.safeRetryCopy
            return
        }

        state = .connecting

        do {
            let request = AccountConnectionRequest(
                provider: .imap,
                emailAddress: normalizedForm.emailAddress,
                incomingServer: normalizedForm.incomingServer,
                port: normalizedForm.port,
                username: normalizedForm.username,
                password: normalizedForm.password
            )
            let connectionService = accountConnectionService
            let connectedAccount = try await Self.connectOnBackgroundTask(request, using: connectionService)
            try Task.checkCancellation()
            let secretReference = try secretStore.store(normalizedForm.password, for: connectedAccount.id)
            do {
                try deferSecretCleanup(secretReference)
            } catch {
                try? secretStore.delete(secretReference)
                throw AccountConnectionFailure.secureStorageUnavailable
            }
            do {
                try Task.checkCancellation()
            } catch {
                do {
                    try secretStore.delete(secretReference)
                } catch {
                    do {
                        try deferSecretCleanup(secretReference)
                    } catch {
                        throw AccountConnectionFailure.secureStorageUnavailable
                    }
                }
                throw error
            }
            let securedAccount = connectedAccount.replacingSecretReference(secretReference)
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
                        throw AccountConnectionFailure.secureStorageUnavailable
                    }
                }
                throw AccountConnectionFailure.accountPersistenceFailed
            }
            cancelDeferredSecretCleanup(secretReference)
            if let replacedSecretReference = saveResult.replacedSecretReference,
               replacedSecretReference != secretReference {
                cleanupReplacedSecretAfterCommit(replacedSecretReference)
            }
            upsertConnectedAccount(securedAccount)
            state = .connected(securedAccount)
            form = normalizedForm.safeRetryCopy
        } catch let failure as AccountConnectionFailure {
            state = .failed(failure)
            form = normalizedForm.safeRetryCopy
        } catch is CancellationError {
            state = .idle
            form = normalizedForm.safeRetryCopy
        } catch is SecureSecretStoreError {
            state = .failed(.secureStorageUnavailable)
            form = normalizedForm.safeRetryCopy
        } catch {
            state = .failed(.connectionFailed)
            form = normalizedForm.safeRetryCopy
        }
    }

    @MainActor
    func processPendingSecretCleanup(using processor: SecretCleanupProcessing) {
        try? processor.processPendingCleanup(using: secretStore)
    }

    private static func missingRequiredFields(in form: IMAPConnectionForm) -> [OnboardingConnectionField] {
        var fields: [OnboardingConnectionField] = []

        if form.emailAddress.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            fields.append(.emailAddress)
        }
        if form.incomingServer.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            fields.append(.incomingServer)
        }
        if form.username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            fields.append(.username)
        }
        if form.port < 1 || form.port > 65_535 {
            fields.append(.port)
        }
        if form.password.rawValue.isEmpty {
            fields.append(.password)
        }

        return fields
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

    private mutating func applyAccountLimitGate(
        for provider: MailProvider,
        normalizedForm: IMAPConnectionForm,
        allowsKnownReconnect: Bool = false
    ) throws -> Bool {
        if allowsKnownReconnect {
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
            form = normalizedForm.safeRetryCopy
            return false
        }
    }

    private func hasKnownReconnectCandidate(for provider: MailProvider, emailAddress: String) -> Bool {
        connectedAccounts.contains {
            $0.provider == provider && $0.emailAddress.caseInsensitiveCompare(emailAddress) == .orderedSame
        }
    }

    private static func connectOnBackgroundTask(
        _ request: AccountConnectionRequest,
        using connectionService: MailAccountConnectionServicing
    ) async throws -> ConnectedMailAccount {
        let task = Task.detached(priority: .userInitiated) {
            try connectionService.connect(request)
        }

        return try await withTaskCancellationHandler {
            try await task.value
        } onCancel: {
            task.cancel()
        }
    }
}
