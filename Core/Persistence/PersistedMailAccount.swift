import Foundation
import SwiftData

@Model
final class PersistedMailAccount {
    @Attribute(.unique) var id: String
    var providerRawValue: String
    var displayName: String
    var emailAddress: String = ""
    var providerConfigurationData: Data = Data()
    var secretReferenceIdentifier: String = ""
    var createdAt: Date

    var provider: MailProvider? {
        MailProvider(rawValue: providerRawValue)
    }

    init(
        id: String,
        provider: MailProvider,
        displayName: String,
        emailAddress: String? = nil,
        providerConfiguration: MailAccountProviderConfiguration,
        secretReferenceIdentifier: String = "",
        createdAt: Date
    ) {
        self.id = id
        self.providerRawValue = provider.rawValue
        self.displayName = displayName
        self.emailAddress = emailAddress ?? displayName
        self.providerConfigurationData = try! Self.encode(providerConfiguration)
        self.secretReferenceIdentifier = secretReferenceIdentifier
        self.createdAt = createdAt
    }

    convenience init(account: ConnectedMailAccount, createdAt: Date = Date()) {
        self.init(
            id: account.id.rawValue,
            provider: account.provider,
            displayName: account.displayName,
            emailAddress: account.emailAddress,
            providerConfiguration: account.providerConfiguration,
            secretReferenceIdentifier: account.secretReference.identifier,
            createdAt: createdAt
        )
    }

    static func encode(_ providerConfiguration: MailAccountProviderConfiguration) throws -> Data {
        try JSONEncoder().encode(providerConfiguration)
    }
}
