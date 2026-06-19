import XCTest

#if canImport(AskErnest)
@testable import AskErnest
#elseif canImport(AskErnestMac)
@testable import AskErnestMac
#endif

final class ArchitectureBoundaryTests: XCTestCase {
    func testFeatureDependenciesUseCoreContractsInsteadOfProviderImplementations() {
        let dependencies = OnboardingFeatureDependencies(
            accountRepository: MailAccountRepositoryContractPlaceholder(),
            agentConfigurationRepository: AgentConfigurationRepositoryContractPlaceholder(),
            auditRecorder: AuditTrustRecorderContractPlaceholder()
        )

        XCTAssertTrue(dependencies.usesCoreMailDomainContract)
        XCTAssertTrue(dependencies.usesAgentConfigurationBoundary)
        XCTAssertTrue(dependencies.usesAuditTrustContract)
        XCTAssertFalse(dependencies.exposesProviderSpecificImplementation)
    }

    func testProviderSyncBoundaryNormalizesProviderPayloadsIntoMailDomain() throws {
        let payload = ProviderMailPayload(
            provider: .gmail,
            providerMessageID: "gmail-message-1",
            providerThreadID: "gmail-thread-1",
            receivedAt: Date(timeIntervalSince1970: 1_714_000_000),
            encryptedSubject: Data([0x01, 0x02]),
            encryptedPreview: Data([0x03, 0x04])
        )

        let message = try ProviderMailNormalizer().normalize(payload)

        XCTAssertEqual(message.id.rawValue, "gmail:gmail-message-1")
        XCTAssertEqual(message.threadID.rawValue, "gmail-thread-1")
        XCTAssertEqual(message.encryptedContent.subjectCiphertext, Data([0x01, 0x02]))
        XCTAssertEqual(message.encryptedContent.previewCiphertext, Data([0x03, 0x04]))
        XCTAssertEqual(message.trustMetadata.source, .providerSync)
        XCTAssertFalse(message.trustMetadata.remoteProcessingAllowed)
    }

    func testAIRuntimeBoundaryConsumesOnlyProviderAgnosticMailSnapshots() {
        let snapshot = MailMessageSnapshot(
            id: MailMessageID("internal-message-1"),
            accountID: MailAccountID("account-1"),
            threadID: MailThreadID("thread-1"),
            receivedAt: Date(timeIntervalSince1970: 1_714_000_000),
            trustMetadata: TrustMetadata(source: .localCache, remoteProcessingAllowed: false)
        )

        let runtimeInput = AIAgentRuntimeInput(message: snapshot)

        XCTAssertEqual(runtimeInput.message.id.rawValue, "internal-message-1")
        XCTAssertFalse(runtimeInput.message.trustMetadata.remoteProcessingAllowed)
        XCTAssertFalse(runtimeInput.containsProviderSpecificPayload)
    }

    func testFeatureAndAIRuntimeSourceDoNotReferenceProviderIntegrationTypes() throws {
        let rootURL = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
        let restrictedDirectories = [
            rootURL.appending(path: "Features"),
            rootURL.appending(path: "Core/AIAgentRuntime")
        ]
        let forbiddenTokens = [
            "ProviderMailPayload",
            "ProviderMailNormalizer",
            "GmailProviderBoundary",
            "OutlookProviderBoundary",
            "IMAPProviderBoundary",
            "IMAPAccountConnectionService"
        ]

        for directory in restrictedDirectories {
            let swiftFiles = try FileManager.default.swiftFiles(under: directory)
            for file in swiftFiles {
                let source = try String(contentsOf: file)
                for token in forbiddenTokens {
                    XCTAssertFalse(
                        source.contains(token),
                        "\(file.path) must not reference provider integration token \(token)"
                    )
                }
            }
        }
    }
}
