import XCTest
import Security

#if canImport(AskErnest)
@testable import AskErnest
#elseif canImport(AskErnestMac)
@testable import AskErnestMac
#endif

final class GmailOnboardingFlowTests: XCTestCase {
    func testAccountSelectionIncludesGmailWithGoogleAuthorizationExpectation() {
        let selection = OnboardingAccountSelectionState.default
        let gmail = selection.supportedAccountTypes.first { $0.provider == .gmail }

        XCTAssertNotNil(gmail)
        XCTAssertEqual(gmail?.displayName, "Gmail")
        XCTAssertEqual(gmail?.requiredConnectionDetails, [])
        XCTAssertTrue(gmail?.connectionExplanation.contains("Google authorization") == true)
        XCTAssertTrue(gmail?.connectionExplanation.contains("tokens securely") == true)
    }

    func testGmailOAuthConfigurationRejectsUnsetOrUnresolvedValues() {
        XCTAssertNil(GmailOAuthConfiguration(clientID: "", redirectURI: "com.askernest.oauth.gmail:/oauth2redirect/google", redirectScheme: "com.askernest.oauth.gmail"))
        XCTAssertNil(GmailOAuthConfiguration(clientID: "   ", redirectURI: "com.askernest.oauth.gmail:/oauth2redirect/google", redirectScheme: "com.askernest.oauth.gmail"))
        XCTAssertNil(GmailOAuthConfiguration(clientID: "$(GMAIL_OAUTH_CLIENT_ID)", redirectURI: "com.askernest.oauth.gmail:/oauth2redirect/google", redirectScheme: "com.askernest.oauth.gmail"))
        XCTAssertNil(GmailOAuthConfiguration(clientID: "client-id", redirectURI: "$(GMAIL_OAUTH_REDIRECT_URI)", redirectScheme: "com.askernest.oauth.gmail"))
        XCTAssertNil(GmailOAuthConfiguration(clientID: "client-id", redirectURI: "com.askernest.oauth.gmail:/oauth2redirect/google", redirectScheme: "$(GMAIL_OAUTH_REDIRECT_SCHEME)"))
        XCTAssertNil(GmailOAuthConfiguration(clientID: "client-id", redirectURI: "com.askernest.oauth.gmail:/oauth2redirect/google", redirectScheme: "9gmail"))
    }

    func testGmailOAuthConfigurationTrimsAndAcceptsResolvedValues() {
        let configuration = GmailOAuthConfiguration(
            clientID: " client-id ",
            redirectURI: " com.askernest.oauth.gmail:/oauth2redirect/google ",
            redirectScheme: " com.askernest.oauth.gmail "
        )

        XCTAssertEqual(configuration?.clientID, "client-id")
        XCTAssertEqual(configuration?.redirectURI, "com.askernest.oauth.gmail:/oauth2redirect/google")
        XCTAssertEqual(configuration?.redirectScheme, "com.askernest.oauth.gmail")
    }

    func testGmailAuthorizationPresentationKeepsRetryAffordanceAccessibleAfterRetryableFailure() {
        let message = ProviderAuthorizationFailure.networkUnavailable.userFacingMessage
        let presentation = GmailAuthorizationPresentation(
            state: .failed(.networkUnavailable),
            message: message
        )

        XCTAssertEqual(presentation.title, "Gmail authorization")
        XCTAssertEqual(presentation.retryButtonLabel, "Connect Gmail")
        XCTAssertEqual(presentation.retryButtonSystemImage, "checkmark.shield")
        XCTAssertEqual(presentation.retryButtonAccessibilityLabel, "Retry Gmail authorization")
        XCTAssertEqual(presentation.messageAccessibilityLabel, message)
    }

    func testGmailAuthorizationPresentationDoesNotAdvertiseRetryForBuildConfigurationFailure() {
        let message = ProviderAuthorizationFailure.configurationUnavailable.userFacingMessage
        let presentation = GmailAuthorizationPresentation(
            state: .failed(.configurationUnavailable),
            message: message
        )

        XCTAssertEqual(presentation.retryButtonAccessibilityLabel, "Connect Gmail")
        XCTAssertEqual(presentation.messageAccessibilityLabel, message)
    }

    @MainActor
    func testSuccessfulGmailAuthorizationStoresTokenAndReturnsConnectedOnboardingState() async {
        let service = RecordingProviderAuthorizationService(result: .success(.fixture))
        let repository = RecordingMailAccountRepository()
        let secretStore = RecordingSecureSecretStore()
        var flow = GmailOnboardingFlow(
            authorizationService: service,
            accountRepository: repository,
            secretStore: secretStore
        )

        await flow.authorizeFromUserInterface()

        XCTAssertEqual(service.requests, [ProviderAuthorizationRequest(provider: .gmail)])
        XCTAssertEqual(secretStore.storedSecrets, [SecretValue("gmail-access-token")])
        XCTAssertEqual(repository.savedAccounts, [.gmailFixture])
        XCTAssertEqual(flow.state, .connected(.gmailFixture))
        XCTAssertEqual(flow.connectedAccounts, [.gmailFixture])
        XCTAssertEqual(flow.userFacingMessage, "Gmail account connected.")
    }

    @MainActor
    func testCancellationAndDenialAreExplicitRetryableStatesWithoutPartialConnection() async {
        var cancellationFlow = GmailOnboardingFlow(
            authorizationService: RecordingProviderAuthorizationService(result: .failure(.cancelled)),
            accountRepository: RecordingMailAccountRepository(),
            secretStore: RecordingSecureSecretStore()
        )
        let deniedRepository = RecordingMailAccountRepository()
        let deniedSecretStore = RecordingSecureSecretStore()
        var deniedFlow = GmailOnboardingFlow(
            authorizationService: RecordingProviderAuthorizationService(result: .failure(.denied)),
            accountRepository: deniedRepository,
            secretStore: deniedSecretStore
        )

        await cancellationFlow.authorizeFromUserInterface()
        await deniedFlow.authorizeFromUserInterface()

        XCTAssertEqual(cancellationFlow.state, .failed(.cancelled))
        XCTAssertTrue(cancellationFlow.state.isRetryable)
        XCTAssertEqual(cancellationFlow.userFacingMessage, "Google authorization was cancelled. You can retry when you are ready.")
        XCTAssertEqual(deniedFlow.state, .failed(.denied))
        XCTAssertTrue(deniedFlow.state.isRetryable)
        XCTAssertEqual(deniedRepository.savedAccounts, [])
        XCTAssertEqual(deniedSecretStore.storedSecrets, [])
    }

    @MainActor
    func testNetworkAndProviderFailuresAreRetryableWithoutPartialConnection() async {
        let networkRepository = RecordingMailAccountRepository()
        let networkSecretStore = RecordingSecureSecretStore()
        var networkFlow = GmailOnboardingFlow(
            authorizationService: RecordingProviderAuthorizationService(result: .failure(.networkUnavailable)),
            accountRepository: networkRepository,
            secretStore: networkSecretStore
        )
        let providerRepository = RecordingMailAccountRepository()
        let providerSecretStore = RecordingSecureSecretStore()
        var providerFlow = GmailOnboardingFlow(
            authorizationService: RecordingProviderAuthorizationService(result: .failure(.providerUnavailable)),
            accountRepository: providerRepository,
            secretStore: providerSecretStore
        )
        let configurationRepository = RecordingMailAccountRepository()
        let configurationSecretStore = RecordingSecureSecretStore()
        var configurationFlow = GmailOnboardingFlow(
            authorizationService: RecordingProviderAuthorizationService(result: .failure(.configurationUnavailable)),
            accountRepository: configurationRepository,
            secretStore: configurationSecretStore
        )

        await networkFlow.authorizeFromUserInterface()
        await providerFlow.authorizeFromUserInterface()
        await configurationFlow.authorizeFromUserInterface()

        XCTAssertEqual(networkFlow.state, .failed(.networkUnavailable))
        XCTAssertTrue(networkFlow.state.isRetryable)
        XCTAssertEqual(networkFlow.userFacingMessage, "Ask Ernest could not reach Google. Check your connection and try again.")
        XCTAssertEqual(networkRepository.savedAccounts, [])
        XCTAssertEqual(networkSecretStore.storedSecrets, [])
        XCTAssertEqual(providerFlow.state, .failed(.providerUnavailable))
        XCTAssertTrue(providerFlow.state.isRetryable)
        XCTAssertEqual(providerFlow.userFacingMessage, "Google authorization is unavailable right now. Try again before continuing.")
        XCTAssertEqual(providerRepository.savedAccounts, [])
        XCTAssertEqual(providerSecretStore.storedSecrets, [])
        XCTAssertEqual(configurationFlow.state, .failed(.configurationUnavailable))
        XCTAssertFalse(configurationFlow.state.isRetryable)
        XCTAssertEqual(configurationFlow.userFacingMessage, "Google authorization is not configured for this build.")
        XCTAssertEqual(configurationRepository.savedAccounts, [])
        XCTAssertEqual(configurationSecretStore.storedSecrets, [])
    }

    @MainActor
    func testSensitiveGmailTokenIsNotExposedInMessagesOrDescriptions() async {
        let service = RecordingProviderAuthorizationService(result: .success(.fixture))
        let repository = RecordingMailAccountRepository()
        let secretStore = RecordingSecureSecretStore()
        var flow = GmailOnboardingFlow(
            authorizationService: service,
            accountRepository: repository,
            secretStore: secretStore
        )

        await flow.authorizeFromUserInterface()

        let token = "gmail-access-token"
        let providerAccountID = "google-account-1"
        let emailAddress = "ben@example.com"
        let displayName = "Ben Example"
        XCTAssertEqual("\(SecretValue(token))", "[REDACTED]")
        XCTAssertFalse("\(GmailAuthorizationCredential.credentialFixture)".contains(token))
        XCTAssertFalse("\(GmailAuthorizationCredential.credentialFixture)".contains(providerAccountID))
        XCTAssertFalse("\(GmailAuthorizationCredential.credentialFixture)".contains(emailAddress))
        XCTAssertFalse("\(GmailAuthorizationCredential.credentialFixture)".contains(displayName))
        XCTAssertFalse("\(ProviderAuthorizationResult.fixture)".contains(token))
        XCTAssertFalse("\(ProviderAuthorizationResult.fixture)".contains(providerAccountID))
        XCTAssertFalse("\(repository.savedAccounts)".contains(token))
        XCTAssertFalse("\(repository.savedAccounts)".contains(providerAccountID))
        XCTAssertFalse(flow.userFacingMessage.contains(token))
        XCTAssertFalse(flow.userFacingMessage.contains(providerAccountID))
    }

    @MainActor
    func testReconnectCleanupFailureIsDeferredWithoutFailingConnectedState() async {
        let replacedReference = StoredSecretReference(identifier: "keychain:old-gmail-ben-example")
        let repository = RecordingMailAccountRepository(
            saveResults: [
                .inserted,
                .updated(replacedSecretReference: replacedReference)
            ]
        )
        let secretStore = RecordingSecureSecretStore(failingDeletes: [replacedReference])
        let cleanupScheduler = RecordingSecretCleanupScheduler()
        var flow = GmailOnboardingFlow(
            authorizationService: RecordingProviderAuthorizationService(result: .success(.fixture)),
            accountRepository: repository,
            secretStore: secretStore,
            secretCleanupScheduler: cleanupScheduler
        )

        await flow.authorizeFromUserInterface()
        await flow.authorizeFromUserInterface()

        XCTAssertEqual(flow.state, .connected(.gmailFixture))
        XCTAssertEqual(flow.connectedAccounts, [.gmailFixture])
        XCTAssertEqual(flow.deferredSecretCleanupReferences, [replacedReference])
        XCTAssertTrue(cleanupScheduler.scheduledReferences.contains(replacedReference))
    }

    func testGmailAuthorizationServiceBuildsProviderAgnosticConnectedAccount() async throws {
        let service = GmailAccountAuthorizationService(
            authorizer: RecordingGmailAuthorizer(result: .success(.credentialFixture))
        )

        let result = try await service.authorize(ProviderAuthorizationRequest(provider: .gmail))

        XCTAssertEqual(result.connectedAccount.provider, .gmail)
        XCTAssertEqual(result.connectedAccount.displayName, "Ben Example")
        XCTAssertEqual(result.connectedAccount.emailAddress, "ben@example.com")
        XCTAssertEqual(result.credential, SecretValue("gmail-access-token"))
        XCTAssertEqual(result.connectedAccount.gmailConfiguration?.providerAccountID, "google-account-1")
        XCTAssertEqual(
            result.connectedAccount.gmailConfiguration?.authorizedScopes,
            [
                "email",
                "https://www.googleapis.com/auth/gmail.readonly",
                "openid",
                "profile"
            ]
        )
    }

    func testGmailAuthorizationServiceMapsProviderFailures() async {
        let service = GmailAccountAuthorizationService(
            authorizer: RecordingGmailAuthorizer(result: .failure(.denied))
        )

        do {
            _ = try await service.authorize(ProviderAuthorizationRequest(provider: .gmail))
            XCTFail("Expected denied authorization to throw")
        } catch {
            XCTAssertEqual(error as? ProviderAuthorizationFailure, .denied)
        }
    }

    func testGmailAuthorizationServiceRejectsMissingRequiredScopes() async {
        let service = GmailAccountAuthorizationService(
            authorizer: RecordingGmailAuthorizer(result: .success(.credentialFixtureMissingGmailScope))
        )

        do {
            _ = try await service.authorize(ProviderAuthorizationRequest(provider: .gmail))
            XCTFail("Expected missing Gmail scope to fail authorization")
        } catch {
            XCTAssertEqual(error as? ProviderAuthorizationFailure, .authorizationFailed)
        }
    }

    func testGmailAuthorizationServiceAcceptsCanonicalGoogleUserInfoScopes() async throws {
        let service = GmailAccountAuthorizationService(
            authorizer: RecordingGmailAuthorizer(result: .success(.credentialFixtureWithCanonicalGoogleScopes))
        )

        let result = try await service.authorize(ProviderAuthorizationRequest(provider: .gmail))

        XCTAssertEqual(result.connectedAccount.provider, .gmail)
        XCTAssertEqual(result.connectedAccount.emailAddress, "ben@example.com")
        XCTAssertEqual(
            result.connectedAccount.gmailConfiguration?.authorizedScopes,
            [
                "https://www.googleapis.com/auth/gmail.readonly",
                "https://www.googleapis.com/auth/userinfo.email",
                "https://www.googleapis.com/auth/userinfo.profile",
                "openid"
            ]
        )
    }

}

private final class RecordingProviderAuthorizationService: ProviderAuthorizationServicing, @unchecked Sendable {
    private let result: Result<ProviderAuthorizationResult, ProviderAuthorizationFailure>
    private(set) var requests: [ProviderAuthorizationRequest] = []

    init(result: Result<ProviderAuthorizationResult, ProviderAuthorizationFailure>) {
        self.result = result
    }

    func authorize(_ request: ProviderAuthorizationRequest) async throws -> ProviderAuthorizationResult {
        requests.append(request)
        return try result.get()
    }
}

private final class RecordingGmailAuthorizer: GmailAuthorizing, @unchecked Sendable {
    private let result: Result<GmailAuthorizationCredential, ProviderAuthorizationFailure>

    init(result: Result<GmailAuthorizationCredential, ProviderAuthorizationFailure>) {
        self.result = result
    }

    func authorize(_ request: GmailAuthorizationRequest) async throws -> GmailAuthorizationCredential {
        return try result.get()
    }
}

private final class RecordingMailAccountRepository: MailAccountRepository {
    let usesMailDomainModels = true
    private(set) var savedAccounts: [ConnectedMailAccount] = []
    private var saveResults: [MailAccountRepositorySaveResult]

    init(saveResults: [MailAccountRepositorySaveResult] = [.inserted]) {
        self.saveResults = saveResults
    }

    func save(_ account: ConnectedMailAccount) throws -> MailAccountRepositorySaveResult {
        savedAccounts.append(account)
        if saveResults.count > 1 {
            return saveResults.removeFirst()
        }
        return saveResults.first ?? .inserted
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

private extension ProviderAuthorizationResult {
    static let fixture = ProviderAuthorizationResult(
        connectedAccount: .gmailPendingFixture,
        credential: SecretValue("gmail-access-token")
    )
}

private extension GmailAuthorizationCredential {
    static let credentialFixture = GmailAuthorizationCredential(
        emailAddress: "ben@example.com",
        displayName: "Ben Example",
        providerAccountID: "google-account-1",
        accessToken: SecretValue("gmail-access-token"),
        grantedScopes: [
            "openid",
            "email",
            "profile",
            "https://www.googleapis.com/auth/gmail.readonly"
        ]
    )

    static let credentialFixtureMissingGmailScope = GmailAuthorizationCredential(
        emailAddress: "ben@example.com",
        displayName: "Ben Example",
        providerAccountID: "google-account-1",
        accessToken: SecretValue("gmail-access-token"),
        grantedScopes: [
            "openid",
            "email",
            "profile"
        ]
    )

    static let credentialFixtureWithCanonicalGoogleScopes = GmailAuthorizationCredential(
        emailAddress: "ben@example.com",
        displayName: "Ben Example",
        providerAccountID: "google-account-1",
        accessToken: SecretValue("gmail-access-token"),
        grantedScopes: [
            "openid",
            "https://www.googleapis.com/auth/userinfo.email",
            "https://www.googleapis.com/auth/userinfo.profile",
            "https://www.googleapis.com/auth/gmail.readonly"
        ]
    )
}

private extension ConnectedMailAccount {
    static let gmailPendingFixture = ConnectedMailAccount(
        id: MailAccountID("gmail-ben-example"),
        provider: .gmail,
        displayName: "Ben Example",
        emailAddress: "ben@example.com",
        providerConfiguration: .oauth(
            OAuthMailAccountConfiguration(
                providerAccountID: "google-account-1",
                authorizedScopes: [
                    "email",
                    "https://www.googleapis.com/auth/gmail.readonly",
                    "openid",
                    "profile"
                ]
            )
        ),
        secretReference: StoredSecretReference(identifier: "pending")
    )

    static let gmailFixture = gmailPendingFixture.replacingSecretReference(
        StoredSecretReference(identifier: "keychain:gmail-ben-example")
    )

    var gmailConfiguration: OAuthMailAccountConfiguration? {
        if case .oauth(let configuration) = providerConfiguration {
            return configuration
        }
        return nil
    }
}
