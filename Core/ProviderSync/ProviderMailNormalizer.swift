import Foundation

enum ProviderMailNormalizationError: Error, Equatable {
    case emptyProviderMessageID
    case emptyProviderThreadID
}

struct ProviderMailNormalizer {
    func normalize(_ payload: ProviderMailPayload) throws -> NormalizedMailMessage {
        guard payload.providerMessageID.isEmpty == false else {
            throw ProviderMailNormalizationError.emptyProviderMessageID
        }

        guard payload.providerThreadID.isEmpty == false else {
            throw ProviderMailNormalizationError.emptyProviderThreadID
        }

        let providerScopedID = "\(payload.provider.rawValue):\(payload.providerMessageID)"

        return NormalizedMailMessage(
            id: MailMessageID(providerScopedID),
            threadID: MailThreadID(payload.providerThreadID),
            receivedAt: payload.receivedAt,
            encryptedContent: try EncryptedMailContent(
                subjectCiphertext: payload.encryptedSubject,
                previewCiphertext: payload.encryptedPreview
            ),
            trustMetadata: TrustMetadata(source: .providerSync, remoteProcessingAllowed: false)
        )
    }
}
