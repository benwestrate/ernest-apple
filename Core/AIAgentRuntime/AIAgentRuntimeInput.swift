import Foundation

struct AIAgentRuntimeInput: Equatable {
    let message: MailMessageSnapshot

    var containsProviderSpecificPayload: Bool {
        false
    }
}
