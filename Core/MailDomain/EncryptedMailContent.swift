import Foundation

enum EncryptedMailContentValidationError: Error, Equatable {
    case emptySubjectCiphertext
    case emptyPreviewCiphertext
}

struct EncryptedMailContent: Equatable {
    let subjectCiphertext: Data
    let previewCiphertext: Data

    init(subjectCiphertext: Data, previewCiphertext: Data) throws {
        guard subjectCiphertext.isEmpty == false else {
            throw EncryptedMailContentValidationError.emptySubjectCiphertext
        }

        guard previewCiphertext.isEmpty == false else {
            throw EncryptedMailContentValidationError.emptyPreviewCiphertext
        }

        self.subjectCiphertext = subjectCiphertext
        self.previewCiphertext = previewCiphertext
    }
}
