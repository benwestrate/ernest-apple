import XCTest
import Security

#if canImport(AskErnest)
@testable import AskErnest
#elseif canImport(AskErnestMac)
@testable import AskErnestMac
#endif

final class IMAPOnboardingFlowTests: XCTestCase {
    func testAccountSelectionIncludesIMAPWithRequiredConnectionDetails() {
        let selection = OnboardingAccountSelectionState.default
        let imap = selection.supportedAccountTypes.first { $0.provider == .imap }

        XCTAssertNotNil(imap)
        XCTAssertEqual(imap?.displayName, "IMAP")
        XCTAssertTrue(imap?.requiredConnectionDetails.contains(.incomingServer) == true)
        XCTAssertTrue(imap?.requiredConnectionDetails.contains(.port) == true)
        XCTAssertTrue(imap?.requiredConnectionDetails.contains(.username) == true)
        XCTAssertTrue(imap?.requiredConnectionDetails.contains(.password) == true)
        XCTAssertTrue(imap?.connectionExplanation.contains("mail server") == true)
    }

    func testRequiredFieldsAreValidatedBeforeConnectionAttempt() {
        let service = RecordingAccountConnectionService(result: .success(.fixture))
        var flow = IMAPOnboardingFlow(
            accountConnectionService: service,
            accountRepository: RecordingMailAccountRepository(),
            secretStore: RecordingSecureSecretStore()
        )

        flow.submit(form: .empty)

        XCTAssertEqual(service.requests.count, 0)
        XCTAssertEqual(flow.state, .failed(.validation(missingFields: [.emailAddress, .incomingServer, .username, .password])))
        XCTAssertEqual(flow.form.password.rawValue, "")
    }

    func testInvalidPortIsValidatedBeforeConnectionAttempt() {
        let service = RecordingAccountConnectionService(result: .success(.fixture))
        var flow = IMAPOnboardingFlow(
            accountConnectionService: service,
            accountRepository: RecordingMailAccountRepository(),
            secretStore: RecordingSecureSecretStore()
        )
        var form = IMAPConnectionForm.validFixture
        form.port = 0

        flow.submit(form: form)

        XCTAssertEqual(service.requests.count, 0)
        XCTAssertEqual(flow.state, .failed(.validation(missingFields: [.port])))
        XCTAssertEqual(flow.userFacingMessage, "Complete port before connecting.")
    }

    func testSuccessfulIMAPConnectionStoresSecretAndReturnsConnectedOnboardingState() {
        let service = RecordingAccountConnectionService(result: .success(.fixture))
        let repository = RecordingMailAccountRepository()
        let secretStore = RecordingSecureSecretStore()
        var flow = IMAPOnboardingFlow(
            accountConnectionService: service,
            accountRepository: repository,
            secretStore: secretStore
        )

        flow.submit(form: .validFixture)

        XCTAssertEqual(service.requests.map(\.provider), [.imap])
        XCTAssertEqual(secretStore.storedSecrets.count, 1)
        XCTAssertEqual(repository.savedAccounts, [.fixture])
        XCTAssertEqual(flow.state, .connected(.fixture))
        XCTAssertEqual(flow.connectedAccounts, [.fixture])
    }

    func testFreeTierBlocksSecondIMAPConnectionBeforeConnectionAttempt() {
        let service = RecordingAccountConnectionService(result: .success(.fixture))
        let repository = RecordingMailAccountRepository(existingAccountCount: 1)
        let secretStore = RecordingSecureSecretStore()
        var flow = IMAPOnboardingFlow(
            accountConnectionService: service,
            accountRepository: repository,
            secretStore: secretStore
        )

        flow.submit(form: .validFixture)

        XCTAssertEqual(service.requests.count, 0)
        XCTAssertEqual(secretStore.storedSecrets, [])
        XCTAssertEqual(repository.savedAccounts, [])
        XCTAssertEqual(flow.connectedAccounts, [])
        XCTAssertEqual(flow.form.password.rawValue, "")
        XCTAssertEqual(flow.userFacingMessage, AccountConnectionLimitPresentation.freeTierSingleAccount.message)
        XCTAssertEqual(flow.state, .blockedByAccountLimit(.freeTierSingleAccount))
    }

    @MainActor
    func testUserInterfaceSubmissionRunsConnectionAndPersistsConnectedState() async {
        let service = RecordingAccountConnectionService(result: .success(.fixture))
        let repository = RecordingMailAccountRepository()
        let secretStore = RecordingSecureSecretStore()
        var flow = IMAPOnboardingFlow(
            accountConnectionService: service,
            accountRepository: repository,
            secretStore: secretStore
        )

        await flow.submitFromUserInterface(form: .validFixture)

        XCTAssertEqual(service.requests.map(\.provider), [.imap])
        XCTAssertEqual(secretStore.storedSecrets.count, 1)
        XCTAssertEqual(repository.savedAccounts, [.fixture])
        XCTAssertEqual(flow.state, .connected(.fixture))
        XCTAssertEqual(flow.form.password.rawValue, "")
    }

    func testStoredSecretCanBeRetrievedByReferenceForLaterSync() throws {
        let secretStore = RecordingSecureSecretStore()
        let reference = try secretStore.store(
            SecretValue("supersecret-password"),
            for: MailAccountID("imap-ben-example")
        )

        XCTAssertEqual(try secretStore.retrieve(reference), SecretValue("supersecret-password"))
    }

    func testIMAPConnectionServiceAuthenticatesAgainstServerBeforeSuccess() throws {
        let authenticator = RecordingIMAPAuthenticator()
        let service = IMAPAccountConnectionService(authenticator: authenticator)

        let account = try service.connect(.validFixture)

        XCTAssertEqual(authenticator.attempts.count, 1)
        XCTAssertEqual(authenticator.attempts.first?.host, "imap.example.com")
        XCTAssertEqual(authenticator.attempts.first?.port, 993)
        XCTAssertEqual(authenticator.attempts.first?.username, "ben@example.com")
        XCTAssertEqual(account.provider, .imap)
        XCTAssertEqual(account.imapConfiguration?.incomingPort, 993)
    }

    func testIMAPConnectionServiceMapsAuthenticationFailures() {
        XCTAssertThrowsError(
            try IMAPAccountConnectionService(authenticator: RecordingIMAPAuthenticator(error: .invalidCredentials))
                .connect(.validFixture)
        ) { error in
            XCTAssertEqual(error as? AccountConnectionFailure, .invalidCredentials)
        }

        XCTAssertThrowsError(
            try IMAPAccountConnectionService(authenticator: RecordingIMAPAuthenticator(error: .networkUnavailable))
                .connect(.validFixture)
        ) { error in
            XCTAssertEqual(error as? AccountConnectionFailure, .networkUnavailable)
        }
    }

    func testIMAPConnectionServiceRejectsCommandDelimiterCredentials() {
        let authenticator = RecordingIMAPAuthenticator()
        let request = AccountConnectionRequest(
            provider: .imap,
            emailAddress: "ben@example.com",
            incomingServer: "imap.example.com",
            port: 993,
            username: "ben@example.com\r\nA002 LOGOUT",
            password: SecretValue("supersecret-password")
        )

        XCTAssertThrowsError(try IMAPAccountConnectionService(authenticator: authenticator).connect(request)) { error in
            XCTAssertEqual(error as? AccountConnectionFailure, .invalidCredentials)
        }
        XCTAssertEqual(authenticator.attempts.count, 0)
    }

    func testIMAPConnectionServiceRejectsCleartextPortsBeforeSendingCredentials() {
        let authenticator = RecordingIMAPAuthenticator()
        let request = AccountConnectionRequest(
            provider: .imap,
            emailAddress: "ben@example.com",
            incomingServer: "imap.example.com",
            port: 143,
            username: "ben@example.com",
            password: SecretValue("supersecret-password")
        )

        XCTAssertThrowsError(try IMAPAccountConnectionService(authenticator: authenticator).connect(request)) { error in
            XCTAssertEqual(error as? AccountConnectionFailure, .invalidServerSettings)
        }
        XCTAssertEqual(authenticator.attempts.count, 0)
    }

    func testIMAPConnectionServiceAllowsCustomTLSPorts() throws {
        let authenticator = RecordingIMAPAuthenticator()
        let request = AccountConnectionRequest(
            provider: .imap,
            emailAddress: "ben@example.com",
            incomingServer: "imap.example.com",
            port: 9993,
            username: "ben@example.com",
            password: SecretValue("supersecret-password")
        )

        let account = try IMAPAccountConnectionService(authenticator: authenticator).connect(request)

        XCTAssertEqual(authenticator.attempts.first?.port, 9993)
        XCTAssertEqual(account.imapConfiguration?.incomingPort, 9993)
    }

    func testNetworkIMAPAuthenticatorRejectsInvalidDirectPortsBeforeNetworkUse() {
        XCTAssertThrowsError(
            try NetworkIMAPAuthenticator(timeout: 0.1).authenticate(
                host: "imap.example.com",
                port: -1,
                username: "ben@example.com",
                password: SecretValue("supersecret-password")
            )
        ) { error in
            XCTAssertEqual(error as? IMAPAuthenticationError, .invalidServerSettings)
        }
    }

    func testIMAPConnectionServiceNormalizesDirectRequests() throws {
        let authenticator = RecordingIMAPAuthenticator()
        let service = IMAPAccountConnectionService(authenticator: authenticator)
        let account = try service.connect(
            AccountConnectionRequest(
                provider: .imap,
                emailAddress: " ben@example.com ",
                incomingServer: " imap.example.com ",
                port: 993,
                username: " ben@example.com ",
                password: SecretValue("supersecret-password")
            )
        )

        XCTAssertEqual(authenticator.attempts.first?.host, "imap.example.com")
        XCTAssertEqual(authenticator.attempts.first?.username, "ben@example.com")
        XCTAssertEqual(account.emailAddress, "ben@example.com")
        XCTAssertEqual(account.imapConfiguration?.incomingServer, "imap.example.com")
    }

    func testIMAPConnectionServiceUsesCollisionResistantAccountIDs() throws {
        let service = IMAPAccountConnectionService(authenticator: RecordingIMAPAuthenticator())
        let first = try service.connect(.validFixture)
        let second = try service.connect(
            AccountConnectionRequest(
                provider: .imap,
                emailAddress: "ben-example@com",
                incomingServer: "imap.example.com",
                port: 993,
                username: "ben-example@com",
                password: SecretValue("supersecret-password")
            )
        )
        let third = try service.connect(
            AccountConnectionRequest(
                provider: .imap,
                emailAddress: "ben@example.com",
                incomingServer: "mail.example.net",
                port: 993,
                username: "ben",
                password: SecretValue("supersecret-password")
            )
        )

        XCTAssertNotEqual(first.id, second.id)
        XCTAssertNotEqual(first.id, third.id)
    }

    func testInvalidCredentialsReturnTrustPreservingCorrectionMessage() {
        let service = RecordingAccountConnectionService(result: .failure(.invalidCredentials))
        var flow = IMAPOnboardingFlow(
            accountConnectionService: service,
            accountRepository: RecordingMailAccountRepository(),
            secretStore: RecordingSecureSecretStore()
        )

        flow.submit(form: .validFixture)

        XCTAssertEqual(flow.state, .failed(.invalidCredentials))
        XCTAssertEqual(flow.userFacingMessage, "Check the email address, username, password, and server settings, then try again.")
        XCTAssertFalse(flow.userFacingMessage.contains(IMAPConnectionForm.validFixture.password.rawValue))
    }

    func testNetworkFailureIsRetryableAndPreservesOnlySafeEnteredValues() {
        let service = RecordingAccountConnectionService(result: .failure(.networkUnavailable))
        var flow = IMAPOnboardingFlow(
            accountConnectionService: service,
            accountRepository: RecordingMailAccountRepository(),
            secretStore: RecordingSecureSecretStore()
        )

        flow.submit(form: .validFixture)

        XCTAssertEqual(flow.state, .failed(.networkUnavailable))
        XCTAssertTrue(flow.state.isRetryable)
        XCTAssertEqual(flow.form.emailAddress, IMAPConnectionForm.validFixture.emailAddress)
        XCTAssertEqual(flow.form.incomingServer, IMAPConnectionForm.validFixture.incomingServer)
        XCTAssertEqual(flow.form.username, IMAPConnectionForm.validFixture.username)
        XCTAssertEqual(flow.form.port, IMAPConnectionForm.validFixture.port)
        XCTAssertEqual(flow.form.password.rawValue, "")
    }

    func testSensitiveValuesAreNotExposedInRequestsAccountsMessagesOrDescriptions() {
        let service = RecordingAccountConnectionService(result: .success(.fixture))
        let repository = RecordingMailAccountRepository()
        let secretStore = RecordingSecureSecretStore()
        var flow = IMAPOnboardingFlow(
            accountConnectionService: service,
            accountRepository: repository,
            secretStore: secretStore
        )

        flow.submit(form: .validFixture)

        let secret = IMAPConnectionForm.validFixture.password.rawValue
        XCTAssertEqual("\(IMAPConnectionForm.validFixture.password)", "[REDACTED]")
        XCTAssertFalse("\(service.requests)".contains(secret))
        XCTAssertFalse("\(repository.savedAccounts)".contains(secret))
        XCTAssertFalse(flow.userFacingMessage.contains(secret))
    }

    func testRepositoryFailureDeletesStoredSecretAndReportsPersistenceFailure() {
        let service = RecordingAccountConnectionService(result: .success(.fixture))
        let secretStore = RecordingSecureSecretStore()
        var flow = IMAPOnboardingFlow(
            accountConnectionService: service,
            accountRepository: FailingMailAccountRepository(),
            secretStore: secretStore
        )

        flow.submit(form: .validFixture)

        XCTAssertEqual(flow.state, .failed(.accountPersistenceFailed))
        XCTAssertEqual(secretStore.deletedReferences, [StoredSecretReference(identifier: "keychain:imap-ben-example")])
    }

    func testRepositoryFailureDefersStoredSecretCleanupWhenDeleteFails() {
        let service = RecordingAccountConnectionService(result: .success(.fixture))
        let secretReference = StoredSecretReference(identifier: "keychain:imap-ben-example")
        let secretStore = RecordingSecureSecretStore(failingDeletes: [secretReference])
        let cleanupScheduler = RecordingSecretCleanupScheduler()
        var flow = IMAPOnboardingFlow(
            accountConnectionService: service,
            accountRepository: FailingMailAccountRepository(),
            secretStore: secretStore,
            secretCleanupScheduler: cleanupScheduler
        )

        flow.submit(form: .validFixture)

        XCTAssertEqual(flow.state, .failed(.accountPersistenceFailed))
        XCTAssertEqual(flow.deferredSecretCleanupReferences, [secretReference])
        XCTAssertEqual(cleanupScheduler.scheduledReferences, [secretReference])
    }

    func testRepositoryFailureRecordsCleanupSchedulingFailure() {
        let service = RecordingAccountConnectionService(result: .success(.fixture))
        let secretReference = StoredSecretReference(identifier: "keychain:imap-ben-example")
        let secretStore = RecordingSecureSecretStore(failingDeletes: [secretReference])
        let fallbackScheduler = RecordingSecretCleanupScheduler()
        var flow = IMAPOnboardingFlow(
            accountConnectionService: service,
            accountRepository: FailingMailAccountRepository(),
            secretStore: secretStore,
            secretCleanupScheduler: FailingSecretCleanupScheduler(),
            secretCleanupFallbackScheduler: fallbackScheduler
        )

        flow.submit(form: .validFixture)

        XCTAssertEqual(flow.state, .failed(.accountPersistenceFailed))
        XCTAssertEqual(flow.deferredSecretCleanupReferences, [secretReference])
        XCTAssertEqual(flow.deferredSecretCleanupSchedulingFailures, [secretReference])
        XCTAssertEqual(fallbackScheduler.scheduledReferences, [secretReference])
    }

    func testSuccessfulReconnectReplacesConnectedAccountAndDeletesSupersededSecret() {
        let service = RecordingAccountConnectionService(result: .success(.fixture))
        let repository = RecordingMailAccountRepository(
            saveResults: [
                .inserted,
                .updated(replacedSecretReference: StoredSecretReference(identifier: "keychain:old-imap-ben-example"))
            ]
        )
        let secretStore = RecordingSecureSecretStore()
        var flow = IMAPOnboardingFlow(
            accountConnectionService: service,
            accountRepository: repository,
            secretStore: secretStore
        )

        flow.submit(form: .validFixture)
        flow.submit(form: .validFixture)

        XCTAssertEqual(flow.connectedAccounts, [.fixture])
        XCTAssertEqual(secretStore.deletedReferences, [StoredSecretReference(identifier: "keychain:old-imap-ben-example")])
    }

    func testReconnectCleanupFailureIsDeferredWithoutFailingConnectedState() {
        let service = RecordingAccountConnectionService(result: .success(.fixture))
        let replacedReference = StoredSecretReference(identifier: "keychain:old-imap-ben-example")
        let repository = RecordingMailAccountRepository(
            saveResults: [
                .inserted,
                .updated(replacedSecretReference: replacedReference)
            ]
        )
        let secretStore = RecordingSecureSecretStore(failingDeletes: [replacedReference])
        let cleanupScheduler = RecordingSecretCleanupScheduler()
        var flow = IMAPOnboardingFlow(
            accountConnectionService: service,
            accountRepository: repository,
            secretStore: secretStore,
            secretCleanupScheduler: cleanupScheduler
        )

        flow.submit(form: .validFixture)
        flow.submit(form: .validFixture)

        XCTAssertEqual(flow.state, .connected(.fixture))
        XCTAssertEqual(flow.connectedAccounts, [.fixture])
        XCTAssertEqual(flow.deferredSecretCleanupReferences, [replacedReference])
        XCTAssertTrue(cleanupScheduler.scheduledReferences.contains(replacedReference))
    }

    func testReconnectCleanupSchedulingFailureIsRecordedWithoutFailingConnectedState() {
        let service = RecordingAccountConnectionService(result: .success(.fixture))
        let replacedReference = StoredSecretReference(identifier: "keychain:old-imap-ben-example")
        let repository = RecordingMailAccountRepository(
            saveResults: [
                .inserted,
                .updated(replacedSecretReference: replacedReference)
            ]
        )
        let secretStore = RecordingSecureSecretStore(failingDeletes: [replacedReference])
        let fallbackScheduler = RecordingSecretCleanupScheduler()
        var flow = IMAPOnboardingFlow(
            accountConnectionService: service,
            accountRepository: repository,
            secretStore: secretStore,
            secretCleanupScheduler: FailingSecretCleanupScheduler(),
            secretCleanupFallbackScheduler: fallbackScheduler
        )

        flow.submit(form: .validFixture)
        flow.submit(form: .validFixture)

        XCTAssertEqual(flow.state, .connected(.fixture))
        XCTAssertEqual(flow.connectedAccounts, [.fixture])
        XCTAssertEqual(flow.deferredSecretCleanupReferences, [replacedReference])
        XCTAssertEqual(flow.deferredSecretCleanupSchedulingFailures, [replacedReference])
        XCTAssertTrue(fallbackScheduler.scheduledReferences.contains(replacedReference))
    }

    func testSubmittedValuesAreTrimmedBeforeConnectionAndPersistence() {
        let service = RecordingAccountConnectionService(result: .success(.fixture))
        var flow = IMAPOnboardingFlow(
            accountConnectionService: service,
            accountRepository: RecordingMailAccountRepository(),
            secretStore: RecordingSecureSecretStore()
        )

        flow.submit(
            form: IMAPConnectionForm(
                emailAddress: " ben@example.com ",
                incomingServer: " imap.example.com ",
                port: 993,
                username: " ben@example.com ",
                password: SecretValue("supersecret-password")
            )
        )

        XCTAssertEqual(service.requests.first?.emailAddress, "ben@example.com")
        XCTAssertEqual(service.requests.first?.incomingServer, "imap.example.com")
        XCTAssertEqual(service.requests.first?.username, "ben@example.com")
    }

    func testValidationMessageNamesMissingFields() {
        let failure = AccountConnectionFailure.validation(missingFields: [.emailAddress, .password])

        XCTAssertEqual(failure.userFacingMessage, "Complete email address and password before connecting.")
    }

    func testIMAPCredentialFormDefinesAccessibilityAndKeyboardHints() throws {
        let sourceURL = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appending(path: "Features/Onboarding/OnboardingEntryView.swift")
        let source = try String(contentsOf: sourceURL, encoding: .utf8)

        XCTAssertTrue(source.contains("TextField(\"Email address\""))
        XCTAssertTrue(source.contains("TextField(\"Incoming mail server\""))
        XCTAssertTrue(source.contains("TextField(\"Username\""))
        XCTAssertTrue(source.contains("SecureField(\"Password\""))
        XCTAssertTrue(source.contains("TextField(\"Port\", text: $portText)"))
        XCTAssertTrue(source.contains(".keyboardType(.numberPad)"))
        XCTAssertTrue(source.contains(".keyboardType(.emailAddress)"))
        XCTAssertTrue(source.contains(".textContentType(.emailAddress)"))
        XCTAssertTrue(source.contains(".textContentType(.password)"))
        XCTAssertTrue(source.contains("@FocusState private var focusedField"))
        XCTAssertTrue(source.contains(".focused($focusedField, equals: .emailAddress)"))
        XCTAssertTrue(source.contains(".focused($focusedField, equals: .password)"))
        XCTAssertTrue(source.contains(".submitLabel(.next)"))
        XCTAssertTrue(source.contains(".scrollDismissesKeyboard(.interactively)"))
        XCTAssertTrue(source.contains("Label(\"Connect IMAP\", systemImage: \"checkmark.shield\")"))
        XCTAssertTrue(source.contains(".accessibilityLabel(message)"))
    }

    func testAccountLimitBlockedViewDefinesUpgradeCancelAndAccessibility() throws {
        let sourceURL = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appending(path: "Features/Onboarding/OnboardingEntryView.swift")
        let source = try String(contentsOf: sourceURL, encoding: .utf8)

        XCTAssertTrue(source.contains("AccountLimitBlockedView"))
        XCTAssertTrue(source.contains("presentation.upgradeButtonLabel"))
        XCTAssertTrue(source.contains("presentation.cancelButtonLabel"))
        XCTAssertTrue(source.contains("onAccountLimitUpgradeRequested()"))
        XCTAssertTrue(source.contains("cancelAccountLimitBlock"))
        XCTAssertTrue(source.contains(".accessibilityLabel(presentation.accessibilityLabel)"))
    }
}

private final class RecordingAccountConnectionService: MailAccountConnectionServicing, @unchecked Sendable {
    private let result: Result<ConnectedMailAccount, AccountConnectionFailure>
    private(set) var requests: [AccountConnectionRequest] = []

    init(result: Result<ConnectedMailAccount, AccountConnectionFailure>) {
        self.result = result
    }

    func connect(_ request: AccountConnectionRequest) throws -> ConnectedMailAccount {
        requests.append(request)
        return try result.get()
    }
}

private final class RecordingMailAccountRepository: MailAccountRepository {
    let usesMailDomainModels = true
    private(set) var savedAccounts: [ConnectedMailAccount] = []
    private let existingAccountCount: Int
    private var saveResults: [MailAccountRepositorySaveResult]

    init(existingAccountCount: Int = 0, saveResults: [MailAccountRepositorySaveResult] = [.inserted]) {
        self.existingAccountCount = existingAccountCount
        self.saveResults = saveResults
    }

    func connectedAccountCount() throws -> Int {
        existingAccountCount + savedAccounts.count
    }

    func save(_ account: ConnectedMailAccount) throws -> MailAccountRepositorySaveResult {
        savedAccounts.append(account)
        if saveResults.count > 1 {
            return saveResults.removeFirst()
        }
        return saveResults.first ?? .inserted
    }
}

private final class FailingMailAccountRepository: MailAccountRepository {
    let usesMailDomainModels = true

    func connectedAccountCount() throws -> Int {
        0
    }

    func save(_ account: ConnectedMailAccount) throws -> MailAccountRepositorySaveResult {
        throw AccountConnectionFailure.accountPersistenceFailed
    }
}

private final class RecordingSecureSecretStore: SecureSecretStoring {
    private(set) var storedSecrets: [SecretValue] = []
    private(set) var deletedReferences: [StoredSecretReference] = []
    private var storedSecretsByReference: [StoredSecretReference: SecretValue] = [:]
    private let failingDeletes: Set<StoredSecretReference>

    init(failingDeletes: Set<StoredSecretReference> = []) {
        self.failingDeletes = failingDeletes
    }

    func store(_ secret: SecretValue, for accountID: MailAccountID) throws -> StoredSecretReference {
        storedSecrets.append(secret)
        let reference = StoredSecretReference(identifier: "keychain:\(accountID.rawValue)")
        storedSecretsByReference[reference] = secret
        return reference
    }

    func retrieve(_ reference: StoredSecretReference) throws -> SecretValue {
        guard let secret = storedSecretsByReference[reference] else {
            throw SecureSecretStoreError.invalidReference
        }
        return secret
    }

    func delete(_ reference: StoredSecretReference) throws {
        if failingDeletes.contains(reference) {
            throw SecureSecretStoreError.unhandledStatus(errSecAuthFailed)
        }
        deletedReferences.append(reference)
        storedSecretsByReference[reference] = nil
    }
}

private final class RecordingSecretCleanupScheduler: SecretCleanupScheduling {
    private(set) var scheduledReferences: [StoredSecretReference] = []
    private(set) var canceledReferences: [StoredSecretReference] = []

    func schedule(_ reference: StoredSecretReference) throws {
        scheduledReferences.append(reference)
    }

    func cancel(_ reference: StoredSecretReference) throws {
        canceledReferences.append(reference)
    }
}

private struct FailingSecretCleanupScheduler: SecretCleanupScheduling {
    func schedule(_ reference: StoredSecretReference) throws {
        throw SecureSecretStoreError.unhandledStatus(errSecDiskFull)
    }

    func cancel(_ reference: StoredSecretReference) throws {}
}

private final class RecordingIMAPAuthenticator: IMAPAuthenticating, @unchecked Sendable {
    struct Attempt: Equatable {
        let host: String
        let port: Int
        let username: String
    }

    private let error: IMAPAuthenticationError?
    private(set) var attempts: [Attempt] = []

    init(error: IMAPAuthenticationError? = nil) {
        self.error = error
    }

    func authenticate(host: String, port: Int, username: String, password: SecretValue) throws {
        attempts.append(Attempt(host: host, port: port, username: username))
        if let error {
            throw error
        }
    }
}

private extension AccountConnectionRequest {
    static var validFixture: AccountConnectionRequest {
        AccountConnectionRequest(
            provider: .imap,
            emailAddress: "ben@example.com",
            incomingServer: "imap.example.com",
            port: 993,
            username: "ben@example.com",
            password: SecretValue("supersecret-password")
        )
    }
}

private extension IMAPConnectionForm {
    static let validFixture = IMAPConnectionForm(
        emailAddress: "ben@example.com",
        incomingServer: "imap.example.com",
        port: 993,
        username: "ben@example.com",
        password: SecretValue("supersecret-password")
    )
}

private extension ConnectedMailAccount {
    static let fixture = ConnectedMailAccount(
        id: MailAccountID("imap-ben-example"),
        provider: .imap,
        displayName: "ben@example.com",
        emailAddress: "ben@example.com",
        providerConfiguration: .imap(
            IMAPMailAccountConfiguration(
                incomingServer: "imap.example.com",
                incomingPort: 993,
                username: "ben@example.com"
            )
        ),
        secretReference: StoredSecretReference(identifier: "keychain:imap-ben-example")
    )

    var imapConfiguration: IMAPMailAccountConfiguration? {
        if case .imap(let configuration) = providerConfiguration {
            return configuration
        }
        return nil
    }
}
