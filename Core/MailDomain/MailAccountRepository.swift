import Foundation

protocol MailAccountRepository {
    var usesMailDomainModels: Bool { get }
    func connectedAccountCount() throws -> Int
    @discardableResult
    func save(_ account: ConnectedMailAccount) throws -> MailAccountRepositorySaveResult
}

struct MailAccountRepositorySaveResult: Equatable {
    let replacedSecretReference: StoredSecretReference?

    static let inserted = MailAccountRepositorySaveResult(replacedSecretReference: nil)

    static func updated(replacedSecretReference: StoredSecretReference?) -> MailAccountRepositorySaveResult {
        MailAccountRepositorySaveResult(replacedSecretReference: replacedSecretReference)
    }
}

struct MailAccountRepositoryContractPlaceholder: MailAccountRepository {
    let usesMailDomainModels = true

    func connectedAccountCount() throws -> Int {
        0
    }

    func save(_ account: ConnectedMailAccount) throws -> MailAccountRepositorySaveResult {
        .inserted
    }
}

struct AccountConnectionLimitPresentation: Equatable, Sendable {
    let title: String
    let message: String
    let upgradeButtonLabel: String
    let cancelButtonLabel: String
    let accessibilityLabel: String

    static let freeTierSingleAccount = AccountConnectionLimitPresentation(
        title: "Free plan account limit",
        message: "The free plan includes one connected email account. Upgrade to add another account, or keep your current account unchanged.",
        upgradeButtonLabel: "View upgrade options",
        cancelButtonLabel: "Keep current account",
        accessibilityLabel: "The free plan includes one connected email account. View upgrade options or keep your current account."
    )
}

enum AccountConnectionLimitDecision: Equatable, Sendable {
    case allowed
    case blocked(AccountConnectionLimitPresentation)
}

struct AccountConnectionLimitPolicy: Sendable {
    let freeTierAccountLimit: Int

    init(freeTierAccountLimit: Int = 1) {
        self.freeTierAccountLimit = freeTierAccountLimit
    }

    func evaluateConnectionRequest(
        provider: MailProvider,
        existingAccountCount: Int
    ) -> AccountConnectionLimitDecision {
        _ = provider
        guard existingAccountCount < freeTierAccountLimit else {
            return .blocked(.freeTierSingleAccount)
        }

        return .allowed
    }
}
