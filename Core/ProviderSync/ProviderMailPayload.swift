import Foundation

struct ProviderMailPayload: Equatable {
    let provider: MailProvider
    let providerMessageID: String
    let providerThreadID: String
    let receivedAt: Date
    let encryptedSubject: Data
    let encryptedPreview: Data
}
