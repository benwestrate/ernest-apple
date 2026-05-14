import Foundation
import SwiftData

@Model
final class PersistedMailMessageRecord {
    @Attribute(.unique) var id: String
    var accountID: String
    var providerRawValue: String
    var providerMessageID: String
    var threadID: String
    var receivedAt: Date
    var encryptedSubject: Data
    var encryptedPreview: Data
    var encryptedBodyReference: Data

    var provider: MailProvider {
        guard let provider = MailProvider(rawValue: providerRawValue) else {
            preconditionFailure("Invalid persisted mail provider: \(providerRawValue)")
        }

        return provider
    }

    init(
        id: String,
        accountID: String,
        provider: MailProvider,
        providerMessageID: String,
        threadID: String,
        receivedAt: Date,
        encryptedSubject: Data,
        encryptedPreview: Data,
        encryptedBodyReference: Data
    ) {
        self.id = id
        self.accountID = accountID
        self.providerRawValue = provider.rawValue
        self.providerMessageID = providerMessageID
        self.threadID = threadID
        self.receivedAt = receivedAt
        self.encryptedSubject = encryptedSubject
        self.encryptedPreview = encryptedPreview
        self.encryptedBodyReference = encryptedBodyReference
    }
}
