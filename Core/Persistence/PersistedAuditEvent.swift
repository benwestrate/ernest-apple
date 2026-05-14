import Foundation
import SwiftData

@Model
final class PersistedAuditEvent {
    @Attribute(.unique) var id: String
    var eventName: String
    var createdAt: Date
    var safeSummary: String

    init(
        id: String,
        eventName: String,
        createdAt: Date,
        safeSummary: String
    ) {
        self.id = id
        self.eventName = eventName
        self.createdAt = createdAt
        self.safeSummary = safeSummary
    }
}
