import Foundation

struct ProviderAuthorizationRequest: Equatable, Sendable {
    let provider: MailProvider
}

struct ProviderAuthorizationResult: Equatable, Sendable, CustomDebugStringConvertible {
    let connectedAccount: ConnectedMailAccount
    let credential: SecretValue

    var debugDescription: String {
        "ProviderAuthorizationResult(connectedAccount: \(connectedAccount.debugDescription), credential: [REDACTED])"
    }
}

protocol ProviderAuthorizationServicing: Sendable {
    func authorize(_ request: ProviderAuthorizationRequest) async throws -> ProviderAuthorizationResult
}

enum ProviderAuthorizationFailure: Error, Equatable, Sendable {
    case cancelled
    case denied
    case networkUnavailable
    case providerUnavailable
    case configurationUnavailable
    case authorizationFailed
    case secureStorageUnavailable
    case accountPersistenceFailed

    var isRetryable: Bool {
        switch self {
        case .cancelled, .denied, .networkUnavailable, .providerUnavailable, .authorizationFailed,
             .secureStorageUnavailable, .accountPersistenceFailed:
            return true
        case .configurationUnavailable:
            return false
        }
    }

    var userFacingMessage: String {
        userFacingMessage(for: .gmail)
    }

    func userFacingMessage(for provider: MailProvider) -> String {
        let providerName = Self.providerName(for: provider)
        switch self {
        case .cancelled:
            return "\(providerName) authorization was cancelled. You can retry when you are ready."
        case .denied:
            return "\(providerName) authorization was not approved. Ask Ernest needs approval before connecting \(providerName)."
        case .networkUnavailable:
            return "Ask Ernest could not reach \(providerName). Check your connection and try again."
        case .providerUnavailable:
            return "\(providerName) authorization is unavailable right now. Try again before continuing."
        case .configurationUnavailable:
            return "\(providerName) authorization is not configured for this build."
        case .authorizationFailed:
            return "Ask Ernest could not complete \(providerName) authorization. Try again before continuing."
        case .secureStorageUnavailable:
            return "Ask Ernest could not store the \(providerName) account securely. Try again before continuing."
        case .accountPersistenceFailed:
            return "Ask Ernest could not save the connected \(providerName) account. Try again before continuing."
        }
    }

    private static func providerName(for provider: MailProvider) -> String {
        switch provider {
        case .gmail:
            return "Google"
        case .outlook:
            return "Outlook"
        case .imap:
            return "provider"
        }
    }
}

struct UnavailableProviderAuthorizationService: ProviderAuthorizationServicing {
    func authorize(_ request: ProviderAuthorizationRequest) async throws -> ProviderAuthorizationResult {
        throw ProviderAuthorizationFailure.providerUnavailable
    }
}
