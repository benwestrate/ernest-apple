import Foundation
import SwiftData

@Model
final class PersistedMailAccount {
    @Attribute(.unique) var id: String
    var providerRawValue: String
    var displayName: String
    var createdAt: Date

    var provider: MailProvider? {
        MailProvider(rawValue: providerRawValue)
    }

    init(
        id: String,
        provider: MailProvider,
        displayName: String,
        createdAt: Date
    ) {
        self.id = id
        self.providerRawValue = provider.rawValue
        self.displayName = displayName
        self.createdAt = createdAt
    }
}
