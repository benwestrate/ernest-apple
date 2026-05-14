import Foundation
import SwiftData

@Model
final class PersistedSecretCleanupReference {
    @Attribute(.unique) var referenceIdentifier: String
    var createdAt: Date

    init(referenceIdentifier: String, createdAt: Date = Date()) {
        self.referenceIdentifier = referenceIdentifier
        self.createdAt = createdAt
    }
}
