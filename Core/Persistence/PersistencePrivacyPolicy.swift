import Foundation

struct PersistencePrivacyPolicy: Equatable {
    let requiresEncryptedMailPayloads: Bool
    let storesRawMailContent: Bool
    let storesProviderSecrets: Bool
    let decryptionBoundary: DecryptionBoundary

    static let localFirstEncryptedMail = PersistencePrivacyPolicy(
        requiresEncryptedMailPayloads: true,
        storesRawMailContent: false,
        storesProviderSecrets: false,
        decryptionBoundary: .runtimeOnlyClient
    )
}

enum DecryptionBoundary: String, Equatable {
    case runtimeOnlyClient
}
