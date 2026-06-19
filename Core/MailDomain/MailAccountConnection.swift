import Foundation

struct ConnectedMailAccount: Equatable, Sendable, CustomDebugStringConvertible {
    let id: MailAccountID
    let provider: MailProvider
    let displayName: String
    let emailAddress: String
    let providerConfiguration: MailAccountProviderConfiguration
    let secretReference: StoredSecretReference

    var debugDescription: String {
        "ConnectedMailAccount(id: \(id.rawValue), provider: \(provider.rawValue), emailAddress: \(emailAddress), providerConfiguration: \(providerConfiguration.debugDescription), secretReference: [REDACTED])"
    }

    func replacingSecretReference(_ secretReference: StoredSecretReference) -> ConnectedMailAccount {
        ConnectedMailAccount(
            id: id,
            provider: provider,
            displayName: displayName,
            emailAddress: emailAddress,
            providerConfiguration: providerConfiguration,
            secretReference: secretReference
        )
    }
}

enum MailAccountProviderConfiguration: Codable, Equatable, Sendable, CustomDebugStringConvertible {
    case none
    case oauth(OAuthMailAccountConfiguration)
    case imap(IMAPMailAccountConfiguration)

    var debugDescription: String {
        switch self {
        case .none:
            return "none"
        case .oauth:
            return "oauth(providerAccountID: [REDACTED], scopes: [REDACTED])"
        case .imap(let configuration):
            return "imap(incomingServer: \(configuration.incomingServer), incomingPort: \(configuration.incomingPort), username: \(configuration.username))"
        }
    }
}

struct OAuthMailAccountConfiguration: Codable, Equatable, Sendable {
    let providerAccountID: String
    let authorizedScopes: [String]
}

struct IMAPMailAccountConfiguration: Codable, Equatable, Sendable {
    let incomingServer: String
    let incomingPort: Int
    let username: String
}

struct AccountConnectionRequest: Equatable, Sendable, CustomDebugStringConvertible {
    let provider: MailProvider
    let emailAddress: String
    let incomingServer: String
    let port: Int
    let username: String
    let password: SecretValue

    var debugDescription: String {
        "AccountConnectionRequest(provider: \(provider.rawValue), emailAddress: \(emailAddress), incomingServer: \(incomingServer), port: \(port), username: \(username), password: [REDACTED])"
    }
}

protocol MailAccountConnectionServicing: Sendable {
    func connect(_ request: AccountConnectionRequest) throws -> ConnectedMailAccount
}

enum OnboardingConnectionField: String, Equatable, CaseIterable, Sendable {
    case emailAddress
    case incomingServer
    case port
    case username
    case password

    var userFacingName: String {
        switch self {
        case .emailAddress:
            return "email address"
        case .incomingServer:
            return "incoming mail server"
        case .port:
            return "port"
        case .username:
            return "username"
        case .password:
            return "password"
        }
    }
}

enum AccountConnectionFailure: Error, Equatable, Sendable {
    case validation(missingFields: [OnboardingConnectionField])
    case invalidCredentials
    case invalidServerSettings
    case networkUnavailable
    case connectionFailed
    case secureStorageUnavailable
    case accountPersistenceFailed

    var isRetryable: Bool {
        switch self {
        case .networkUnavailable, .connectionFailed, .invalidCredentials, .invalidServerSettings, .validation:
            return true
        case .secureStorageUnavailable, .accountPersistenceFailed:
            return false
        }
    }

    var userFacingMessage: String {
        switch self {
        case .validation(let missingFields):
            return "Complete \(Self.list(missingFields.map(\.userFacingName))) before connecting."
        case .invalidCredentials:
            return "Check the email address, username, password, and server settings, then try again."
        case .invalidServerSettings:
            return "Check the incoming mail server and use TLS IMAP port 993, then try again."
        case .networkUnavailable:
            return "Ask Ernest could not reach the mail server. Check your connection and try again."
        case .connectionFailed:
            return "Ask Ernest could not complete the IMAP connection. Check the server settings and try again."
        case .secureStorageUnavailable:
            return "Ask Ernest could not store the account securely. Try again before continuing."
        case .accountPersistenceFailed:
            return "Ask Ernest could not save the connected account. Try again before continuing."
        }
    }

    private static func list(_ values: [String]) -> String {
        switch values.count {
        case 0:
            return "the required IMAP settings"
        case 1:
            return values[0]
        case 2:
            return "\(values[0]) and \(values[1])"
        default:
            return "\(values.dropLast().joined(separator: ", ")), and \(values.last ?? "")"
        }
    }
}
