import Foundation

protocol MailAccountRepository {
    var usesMailDomainModels: Bool { get }
}

struct MailAccountRepositoryContractPlaceholder: MailAccountRepository {
    let usesMailDomainModels = true
}
