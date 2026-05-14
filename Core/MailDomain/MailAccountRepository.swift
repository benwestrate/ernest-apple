import Foundation

protocol MailAccountRepository {
    var usesMailDomainModels: Bool { get }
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

    func save(_ account: ConnectedMailAccount) throws -> MailAccountRepositorySaveResult {
        .inserted
    }
}
