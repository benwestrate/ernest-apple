import Foundation

struct MailMessageSnapshot: Equatable {
    let id: MailMessageID
    let accountID: MailAccountID
    let threadID: MailThreadID
    let receivedAt: Date
    let trustMetadata: TrustMetadata
}

struct NormalizedMailMessage: Equatable {
    let id: MailMessageID
    let threadID: MailThreadID
    let receivedAt: Date
    let encryptedContent: EncryptedMailContent
    let trustMetadata: TrustMetadata
}
