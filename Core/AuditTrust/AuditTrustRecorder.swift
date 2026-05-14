import Foundation

protocol AuditTrustRecording {
    var recordsTrustEvents: Bool { get }
}

struct AuditTrustRecorderContractPlaceholder: AuditTrustRecording {
    let recordsTrustEvents = true
}
