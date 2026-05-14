import Foundation

struct LocalAIRuntimeBoundary {
    func accepts(_ snapshot: MailMessageSnapshot) -> Bool {
        snapshot.trustMetadata.source == .localCache
    }
}
