import XCTest
import SwiftData

#if canImport(AskErnest)
@testable import AskErnest
#elseif canImport(AskErnestMac)
@testable import AskErnestMac
#endif

final class PersistenceFoundationTests: XCTestCase {
    @MainActor
    func testModelContainerCanBeCreatedForEncryptedLocalMailCache() throws {
        let container = try AskErnestModelContainerFactory.makeInMemoryContainer()
        let context = ModelContext(container)

        let account = PersistedMailAccount(
            id: "account-1",
            provider: .gmail,
            displayName: "Primary",
            providerConfiguration: .none,
            createdAt: Date(timeIntervalSince1970: 1_714_000_000)
        )
        let message = PersistedMailMessageRecord(
            id: "message-1",
            accountID: account.id,
            provider: .gmail,
            providerMessageID: "gmail-message-1",
            threadID: "thread-1",
            receivedAt: Date(timeIntervalSince1970: 1_714_000_010),
            encryptedSubject: Data([0x01]),
            encryptedPreview: Data([0x02]),
            encryptedBodyReference: Data([0x03])
        )

        context.insert(account)
        context.insert(message)
        try context.save()

        let descriptor = FetchDescriptor<PersistedMailMessageRecord>()
        let records = try context.fetch(descriptor)

        XCTAssertEqual(records.count, 1)
        XCTAssertEqual(records.first?.encryptedSubject, Data([0x01]))
        XCTAssertEqual(records.first?.encryptedPreview, Data([0x02]))
        XCTAssertEqual(records.first?.encryptedBodyReference, Data([0x03]))
    }

    func testPersistencePrivacyPolicyPreservesRuntimeOnlyDecryptionBoundary() {
        let policy = PersistencePrivacyPolicy.localFirstEncryptedMail

        XCTAssertTrue(policy.requiresEncryptedMailPayloads)
        XCTAssertFalse(policy.storesRawMailContent)
        XCTAssertFalse(policy.storesProviderSecrets)
        XCTAssertEqual(policy.decryptionBoundary, .runtimeOnlyClient)
    }

    func testPersistedProviderDecodingFailsClosedForInvalidRawValues() {
        let account = PersistedMailAccount(
            id: "account-1",
            provider: .gmail,
            displayName: "Primary",
            providerConfiguration: .none,
            createdAt: Date(timeIntervalSince1970: 1_714_000_000)
        )

        account.providerRawValue = "unknown-provider"

        XCTAssertNil(account.provider)
    }

    func testEncryptedMailContentRejectsEmptyCiphertext() throws {
        XCTAssertThrowsError(
            try EncryptedMailContent(subjectCiphertext: Data(), previewCiphertext: Data([0x01]))
        ) { error in
            XCTAssertEqual(error as? EncryptedMailContentValidationError, .emptySubjectCiphertext)
        }

        XCTAssertThrowsError(
            try EncryptedMailContent(subjectCiphertext: Data([0x01]), previewCiphertext: Data())
        ) { error in
            XCTAssertEqual(error as? EncryptedMailContentValidationError, .emptyPreviewCiphertext)
        }
    }

    @MainActor
    func testProductionModelContainerUsesSecurePersistenceFactory() throws {
        let container = try AskErnestModelContainerFactory.makeContainer(
            isStoredInMemoryOnly: true,
            secureStorageBoundary: .localFirstDefault,
            privacyPolicy: .localFirstEncryptedMail
        )

        XCTAssertEqual(container.schema.entities.count, AskErnestModelContainerFactory.modelTypes.count)
    }
}
