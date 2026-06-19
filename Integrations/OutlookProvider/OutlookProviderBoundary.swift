import Foundation
import CryptoKit
import AuthenticationServices
import Security
#if os(iOS)
import UIKit
#elseif os(macOS)
import AppKit
#endif

struct OutlookProviderBoundary: Equatable {
    let provider: MailProvider = .outlook
}

struct OutlookAuthorizationRequest: Equatable, Sendable {
    let scopes: [String]
}

struct OutlookAuthorizationCredential: Equatable, Sendable, CustomStringConvertible, CustomDebugStringConvertible {
    let emailAddress: String
    let displayName: String
    let providerAccountID: String
    let accessToken: SecretValue
    let grantedScopes: [String]

    var description: String {
        debugDescription
    }

    var debugDescription: String {
        "OutlookAuthorizationCredential(emailAddress: [REDACTED], displayName: [REDACTED], providerAccountID: [REDACTED], accessToken: [REDACTED], grantedScopes: [REDACTED])"
    }
}

protocol OutlookAuthorizing: Sendable {
    func authorize(_ request: OutlookAuthorizationRequest) async throws -> OutlookAuthorizationCredential
}

struct OutlookAccountAuthorizationService: ProviderAuthorizationServicing {
    private let authorizer: OutlookAuthorizing

    init(authorizer: OutlookAuthorizing = SystemOutlookAuthorizer()) {
        self.authorizer = authorizer
    }

    func authorize(_ request: ProviderAuthorizationRequest) async throws -> ProviderAuthorizationResult {
        guard request.provider == .outlook else {
            throw ProviderAuthorizationFailure.providerUnavailable
        }

        let credential: OutlookAuthorizationCredential
        do {
            credential = try await authorizer.authorize(
                OutlookAuthorizationRequest(scopes: Self.requiredScopes)
            )
        } catch let failure as ProviderAuthorizationFailure {
            throw failure
        } catch is CancellationError {
            throw ProviderAuthorizationFailure.cancelled
        } catch {
            throw ProviderAuthorizationFailure.authorizationFailed
        }

        let emailAddress = credential.emailAddress.trimmingCharacters(in: .whitespacesAndNewlines)
        let displayName = credential.displayName.trimmingCharacters(in: .whitespacesAndNewlines)
        let providerAccountID = credential.providerAccountID.trimmingCharacters(in: .whitespacesAndNewlines)

        guard emailAddress.isEmpty == false,
              providerAccountID.isEmpty == false,
              credential.accessToken.rawValue.isEmpty == false,
              Self.requiredScopes.allSatisfy({ outlookGrantedScopes(credential.grantedScopes, satisfy: $0) }) else {
            throw ProviderAuthorizationFailure.authorizationFailed
        }

        let account = ConnectedMailAccount(
            id: MailAccountID(Self.accountID(emailAddress: emailAddress, providerAccountID: providerAccountID)),
            provider: .outlook,
            displayName: displayName.isEmpty ? emailAddress : displayName,
            emailAddress: emailAddress,
            providerConfiguration: .oauth(
                OAuthMailAccountConfiguration(
                    providerAccountID: providerAccountID,
                    authorizedScopes: credential.grantedScopes.sorted {
                        $0.localizedCaseInsensitiveCompare($1) == .orderedAscending
                    }
                )
            ),
            secretReference: StoredSecretReference(identifier: "pending")
        )

        return ProviderAuthorizationResult(
            connectedAccount: account,
            credential: credential.accessToken
        )
    }

    private static let requiredScopes = [
        "openid",
        "profile",
        "offline_access",
        "https://graph.microsoft.com/User.Read",
        "https://graph.microsoft.com/Mail.Read"
    ]

    private static func accountID(emailAddress: String, providerAccountID: String) -> String {
        let accountIdentity = lengthPrefixedIdentity([
            emailAddress.lowercased(),
            providerAccountID
        ])
        let digest = SHA256.hash(data: Data(accountIdentity.utf8))
        let hexDigest = digest.map { String(format: "%02x", $0) }.joined()
        return "outlook-\(hexDigest)"
    }

    private static func lengthPrefixedIdentity(_ components: [String]) -> String {
        components
            .map { "\($0.utf8.count):\($0)" }
            .joined(separator: "|")
    }
}

final class SystemOutlookAuthorizer: OutlookAuthorizing, @unchecked Sendable {
    private let configurationProvider: @Sendable () -> OutlookOAuthConfiguration?
    private let urlSession: URLSession

    init(
        configurationProvider: @escaping @Sendable () -> OutlookOAuthConfiguration? = { OutlookOAuthConfiguration.default },
        urlSession: URLSession = .shared
    ) {
        self.configurationProvider = configurationProvider
        self.urlSession = urlSession
    }

    func authorize(_ request: OutlookAuthorizationRequest) async throws -> OutlookAuthorizationCredential {
        guard let configuration = configurationProvider() else {
            throw ProviderAuthorizationFailure.configurationUnavailable
        }

        let pkce = try OutlookPKCEChallenge()
        let state = try OutlookOAuthState()
        let authorizationURL = try Self.authorizationURL(
            configuration: configuration,
            request: request,
            codeChallenge: pkce.codeChallenge,
            state: state.value
        )
        let callbackURL = try await openAuthorizationSession(
            authorizationURL: authorizationURL,
            callbackScheme: configuration.redirectScheme
        )
        let callbackValues = Self.callbackValues(from: callbackURL)

        if let callbackError = callbackValues.error {
            guard callbackValues.state == state.value else {
                throw ProviderAuthorizationFailure.authorizationFailed
            }
            throw callbackError == "access_denied"
                ? ProviderAuthorizationFailure.denied
                : ProviderAuthorizationFailure.authorizationFailed
        }

        guard callbackValues.state == state.value else {
            throw ProviderAuthorizationFailure.authorizationFailed
        }
        guard let authorizationCode = callbackValues.code,
              authorizationCode.isEmpty == false else {
            throw ProviderAuthorizationFailure.authorizationFailed
        }

        let token = try await exchangeAuthorizationCode(
            authorizationCode,
            configuration: configuration,
            codeVerifier: pkce.codeVerifier,
            scopes: request.scopes
        )
        let userInfo = try await fetchUserInfo(accessToken: token.accessToken)
        let grantedScopes = token.scope.split(separator: " ").map(String.init)
        guard token.refreshToken?.isEmpty == false,
              request.scopes.allSatisfy({ outlookGrantedScopes(grantedScopes, satisfy: $0) }) else {
            throw ProviderAuthorizationFailure.authorizationFailed
        }
        let tokenSecret = try Self.secretValue(from: token)

        return OutlookAuthorizationCredential(
            emailAddress: userInfo.emailAddress,
            displayName: userInfo.displayName ?? userInfo.emailAddress,
            providerAccountID: userInfo.id,
            accessToken: tokenSecret,
            grantedScopes: grantedScopes.sorted {
                $0.localizedCaseInsensitiveCompare($1) == .orderedAscending
            }
        )
    }

    @MainActor
    private func openAuthorizationSession(
        authorizationURL: URL,
        callbackScheme: String
    ) async throws -> URL {
        let sessionRunner = OutlookOAuthAuthorizationSessionRunner()
        return try await withTaskCancellationHandler {
            try await sessionRunner.open(
                authorizationURL: authorizationURL,
                callbackScheme: callbackScheme
            )
        } onCancel: {
            Task { @MainActor in
                sessionRunner.cancel()
            }
        }
    }

    private func exchangeAuthorizationCode(
        _ code: String,
        configuration: OutlookOAuthConfiguration,
        codeVerifier: String,
        scopes: [String]
    ) async throws -> OutlookOAuthTokenResponse {
        var request = URLRequest(url: URL(string: "https://login.microsoftonline.com/common/oauth2/v2.0/token")!)
        request.httpMethod = "POST"
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.httpBody = Self.formEncodedBody([
            "client_id": configuration.clientID,
            "code": code,
            "code_verifier": codeVerifier,
            "grant_type": "authorization_code",
            "redirect_uri": configuration.redirectURI,
            "scope": scopes.joined(separator: " ")
        ])

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await urlSession.data(for: request)
        } catch is CancellationError {
            throw ProviderAuthorizationFailure.cancelled
        } catch {
            throw ProviderAuthorizationFailure.networkUnavailable
        }

        guard (response as? HTTPURLResponse)?.statusCode == 200 else {
            throw ProviderAuthorizationFailure.authorizationFailed
        }

        do {
            return try JSONDecoder().decode(OutlookOAuthTokenResponse.self, from: data)
        } catch {
            throw ProviderAuthorizationFailure.authorizationFailed
        }
    }

    private func fetchUserInfo(accessToken: String) async throws -> OutlookGraphUserInfo {
        var request = URLRequest(url: URL(string: "https://graph.microsoft.com/v1.0/me?$select=id,displayName,mail,userPrincipalName")!)
        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await urlSession.data(for: request)
        } catch is CancellationError {
            throw ProviderAuthorizationFailure.cancelled
        } catch {
            throw ProviderAuthorizationFailure.networkUnavailable
        }

        guard (response as? HTTPURLResponse)?.statusCode == 200 else {
            throw ProviderAuthorizationFailure.authorizationFailed
        }

        do {
            return try JSONDecoder().decode(OutlookGraphUserInfo.self, from: data)
        } catch {
            throw ProviderAuthorizationFailure.authorizationFailed
        }
    }

    private static func authorizationURL(
        configuration: OutlookOAuthConfiguration,
        request: OutlookAuthorizationRequest,
        codeChallenge: String,
        state: String
    ) throws -> URL {
        var components = URLComponents(string: "https://login.microsoftonline.com/common/oauth2/v2.0/authorize")
        components?.queryItems = [
            URLQueryItem(name: "client_id", value: configuration.clientID),
            URLQueryItem(name: "code_challenge", value: codeChallenge),
            URLQueryItem(name: "code_challenge_method", value: "S256"),
            URLQueryItem(name: "prompt", value: "select_account"),
            URLQueryItem(name: "redirect_uri", value: configuration.redirectURI),
            URLQueryItem(name: "response_type", value: "code"),
            URLQueryItem(name: "scope", value: request.scopes.joined(separator: " ")),
            URLQueryItem(name: "state", value: state)
        ]
        guard let url = components?.url else {
            throw ProviderAuthorizationFailure.authorizationFailed
        }
        return url
    }

    private static func callbackValues(from callbackURL: URL) -> OutlookOAuthCallbackValues {
        let queryItems = URLComponents(url: callbackURL, resolvingAgainstBaseURL: false)?.queryItems
        return OutlookOAuthCallbackValues(
            code: queryItems?.first { $0.name == "code" }?.value,
            state: queryItems?.first { $0.name == "state" }?.value,
            error: queryItems?.first { $0.name == "error" }?.value,
            errorDescription: queryItems?.first { $0.name == "error_description" }?.value
        )
    }

    private static func secretValue(from token: OutlookOAuthTokenResponse) throws -> SecretValue {
        let data = try JSONEncoder().encode(token)
        guard let value = String(data: data, encoding: .utf8) else {
            throw ProviderAuthorizationFailure.authorizationFailed
        }
        return SecretValue(value)
    }

    private static func formEncodedBody(_ values: [String: String]) -> Data {
        values
            .map { key, value in
                "\(Self.formEncode(key))=\(Self.formEncode(value))"
            }
            .sorted()
            .joined(separator: "&")
            .data(using: .utf8) ?? Data()
    }

    private static func formEncode(_ value: String) -> String {
        var allowed = CharacterSet.urlQueryAllowed
        allowed.remove(charactersIn: "&+=?")
        return value.addingPercentEncoding(withAllowedCharacters: allowed) ?? value
    }
}

struct OutlookOAuthConfiguration: Equatable, Sendable {
    let clientID: String
    let redirectURI: String
    let redirectScheme: String

    init?(clientID: String, redirectURI: String, redirectScheme: String) {
        let trimmedClientID = clientID.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedRedirectURI = redirectURI.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedRedirectScheme = redirectScheme.trimmingCharacters(in: .whitespacesAndNewlines)

        guard Self.isResolved(trimmedClientID),
              Self.isResolved(trimmedRedirectURI),
              Self.isResolved(trimmedRedirectScheme),
              Self.isValidScheme(trimmedRedirectScheme),
              let redirectURL = URL(string: trimmedRedirectURI),
              redirectURL.scheme == trimmedRedirectScheme else {
            return nil
        }

        self.clientID = trimmedClientID
        self.redirectURI = trimmedRedirectURI
        self.redirectScheme = trimmedRedirectScheme
    }

    static var `default`: OutlookOAuthConfiguration? {
        configured(
            environment: ProcessInfo.processInfo.environment,
            infoDictionary: Bundle.main.infoDictionary ?? [:]
        )
    }

    static func configured(
        environment: [String: String],
        infoDictionary: [String: Any]
    ) -> OutlookOAuthConfiguration? {
        guard let clientID = Self.configurationValue(
                infoDictionaryKey: "OutlookOAuthClientID",
                environmentKey: "OUTLOOK_OAUTH_CLIENT_ID",
                environment: environment,
                infoDictionary: infoDictionary
              ),
              let redirectURI = Self.configurationValue(
                infoDictionaryKey: "OutlookOAuthRedirectURI",
                environmentKey: "OUTLOOK_OAUTH_REDIRECT_URI",
                environment: environment,
                infoDictionary: infoDictionary
              ),
              let redirectScheme = Self.configurationValue(
                infoDictionaryKey: "OutlookOAuthRedirectScheme",
                environmentKey: "OUTLOOK_OAUTH_REDIRECT_SCHEME",
                environment: environment,
                infoDictionary: infoDictionary
              ),
              let configuration = OutlookOAuthConfiguration(
                clientID: clientID,
                redirectURI: redirectURI,
                redirectScheme: redirectScheme
              ) else {
            return nil
        }
        return configuration
    }

    private static func configurationValue(
        infoDictionaryKey: String,
        environmentKey: String,
        environment: [String: String],
        infoDictionary: [String: Any]
    ) -> String? {
        if let environmentValue = environment[environmentKey],
           isResolved(environmentValue.trimmingCharacters(in: .whitespacesAndNewlines)) {
            return environmentValue
        }
        return infoDictionary[infoDictionaryKey] as? String
    }

    private static func isResolved(_ value: String) -> Bool {
        value.isEmpty == false && value.contains("$(") == false
    }

    private static func isValidScheme(_ scheme: String) -> Bool {
        guard let firstScalar = scheme.unicodeScalars.first,
              CharacterSet.letters.contains(firstScalar) else {
            return false
        }

        var allowed = CharacterSet.alphanumerics
        allowed.insert(charactersIn: "+-.")
        return scheme.rangeOfCharacter(from: allowed.inverted) == nil
    }
}

private struct OutlookOAuthCallbackValues {
    let code: String?
    let state: String?
    let error: String?
    let errorDescription: String?
}

private func outlookGrantedScopes(_ grantedScopes: [String], satisfy requiredScope: String) -> Bool {
    grantedScopes.contains { grantedScope in
        grantedScope.caseInsensitiveCompare(requiredScope) == .orderedSame
            || grantedScope.caseInsensitiveCompare("https://graph.microsoft.com/\(requiredScope)") == .orderedSame
            || "https://graph.microsoft.com/\(grantedScope)".caseInsensitiveCompare(requiredScope) == .orderedSame
    }
}

private struct OutlookOAuthTokenResponse: Codable, Equatable {
    let accessToken: String
    let refreshToken: String?
    let expiresIn: Int?
    let scope: String
    let tokenType: String?

    enum CodingKeys: String, CodingKey {
        case accessToken = "access_token"
        case refreshToken = "refresh_token"
        case expiresIn = "expires_in"
        case scope
        case tokenType = "token_type"
    }
}

private struct OutlookGraphUserInfo: Decodable {
    let id: String
    let displayName: String?
    let mail: String?
    let userPrincipalName: String

    var emailAddress: String {
        guard let mail,
              mail.isEmpty == false else {
            return userPrincipalName
        }
        return mail
    }
}

private struct OutlookPKCEChallenge {
    let codeVerifier: String
    let codeChallenge: String

    init() throws {
        var bytes = [UInt8](repeating: 0, count: 32)
        let status = SecRandomCopyBytes(kSecRandomDefault, bytes.count, &bytes)
        guard status == errSecSuccess else {
            throw ProviderAuthorizationFailure.authorizationFailed
        }
        codeVerifier = Data(bytes).outlookBase64URLEncodedString()
        let digest = SHA256.hash(data: Data(codeVerifier.utf8))
        codeChallenge = Data(digest).outlookBase64URLEncodedString()
    }
}

private struct OutlookOAuthState {
    let value: String

    init() throws {
        var bytes = [UInt8](repeating: 0, count: 32)
        let status = SecRandomCopyBytes(kSecRandomDefault, bytes.count, &bytes)
        guard status == errSecSuccess else {
            throw ProviderAuthorizationFailure.authorizationFailed
        }
        value = Data(bytes).outlookBase64URLEncodedString()
    }
}

private extension Data {
    func outlookBase64URLEncodedString() -> String {
        base64EncodedString()
            .replacingOccurrences(of: "+", with: "-")
            .replacingOccurrences(of: "/", with: "_")
            .replacingOccurrences(of: "=", with: "")
    }
}

@MainActor
private final class OutlookOAuthAuthorizationSessionRunner: NSObject, ASWebAuthenticationPresentationContextProviding {
    private var session: ASWebAuthenticationSession?

    func open(authorizationURL: URL, callbackScheme: String) async throws -> URL {
        try await withCheckedThrowingContinuation { continuation in
            let completionHandler = OutlookOAuthAuthorizationSessionCompletion.make { [weak self] result in
                Task { @MainActor in
                    self?.session = nil
                    switch result {
                    case .success(let callbackURL):
                        continuation.resume(returning: callbackURL)
                    case .failure(let failure):
                        continuation.resume(throwing: failure)
                    }
                }
            }
            session = ASWebAuthenticationSession(
                url: authorizationURL,
                callbackURLScheme: callbackScheme,
                completionHandler: completionHandler
            )
            session?.presentationContextProvider = self
            session?.prefersEphemeralWebBrowserSession = true
            guard session?.start() == true else {
                session = nil
                continuation.resume(throwing: ProviderAuthorizationFailure.providerUnavailable)
                return
            }
        }
    }

    func cancel() {
        session?.cancel()
    }

    func presentationAnchor(for session: ASWebAuthenticationSession) -> ASPresentationAnchor {
        #if os(iOS)
        let foregroundScene = UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .first { $0.activationState == .foregroundActive }
        return foregroundScene?.windows.first { $0.isKeyWindow } ?? ASPresentationAnchor()
        #elseif os(macOS)
        return NSApplication.shared.keyWindow ?? ASPresentationAnchor()
        #else
        return ASPresentationAnchor()
        #endif
    }
}

private enum OutlookOAuthAuthorizationSessionCompletion {
    typealias Handler = @Sendable (Result<URL, ProviderAuthorizationFailure>) -> Void

    static func make(_ handler: @escaping Handler) -> (URL?, Error?) -> Void {
        { callbackURL, error in
            handler(result(callbackURL: callbackURL, error: error))
        }
    }

    private static func result(callbackURL: URL?, error: Error?) -> Result<URL, ProviderAuthorizationFailure> {
        if let error = error as? ASWebAuthenticationSessionError,
           error.code == .canceledLogin {
            return .failure(.cancelled)
        }
        if error != nil {
            return .failure(.authorizationFailed)
        }
        guard let callbackURL else {
            return .failure(.denied)
        }
        return .success(callbackURL)
    }
}
