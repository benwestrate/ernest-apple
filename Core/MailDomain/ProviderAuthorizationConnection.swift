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
        case .cancelled, .denied, .networkUnavailable, .providerUnavailable, .authorizationFailed:
            return true
        case .configurationUnavailable, .secureStorageUnavailable, .accountPersistenceFailed:
            return false
        }
    }

    var userFacingMessage: String {
        switch self {
        case .cancelled:
            return "Google authorization was cancelled. You can retry when you are ready."
        case .denied:
            return "Google authorization was not approved. Ask Ernest needs approval before connecting Gmail."
        case .networkUnavailable:
            return "Ask Ernest could not reach Google. Check your connection and try again."
        case .providerUnavailable:
            return "Google authorization is unavailable right now. Try again before continuing."
        case .configurationUnavailable:
            return "Google authorization is not configured for this build."
        case .authorizationFailed:
            return "Ask Ernest could not complete Google authorization. Try again before continuing."
        case .secureStorageUnavailable:
            return "Ask Ernest could not store the Gmail account securely. Try again before continuing."
        case .accountPersistenceFailed:
            return "Ask Ernest could not save the connected Gmail account. Try again before continuing."
        }
    }
}

struct UnavailableProviderAuthorizationService: ProviderAuthorizationServicing {
    func authorize(_ request: ProviderAuthorizationRequest) async throws -> ProviderAuthorizationResult {
        throw ProviderAuthorizationFailure.providerUnavailable
    }
}
