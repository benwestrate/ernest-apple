import XCTest

#if canImport(AskErnest)
@testable import AskErnest
#elseif canImport(AskErnestMac)
@testable import AskErnestMac
#endif

final class AIRuntimeBoundaryTests: XCTestCase {
    func testRemoteAIOrchestrationRequiresExplicitOptInAndBackendProxy() {
        let policy = RemoteAIOrchestrationPolicy.localFirstDefault
        let localOnlySnapshot = MailMessageSnapshot(
            id: MailMessageID("message-1"),
            accountID: MailAccountID("account-1"),
            threadID: MailThreadID("thread-1"),
            receivedAt: Date(timeIntervalSince1970: 1_714_000_000),
            trustMetadata: TrustMetadata(source: .localCache, remoteProcessingAllowed: false)
        )
        let remoteAllowedSnapshot = MailMessageSnapshot(
            id: MailMessageID("message-2"),
            accountID: MailAccountID("account-1"),
            threadID: MailThreadID("thread-1"),
            receivedAt: Date(timeIntervalSince1970: 1_714_000_010),
            trustMetadata: TrustMetadata(source: .localCache, remoteProcessingAllowed: true)
        )
        let consent = RemoteAIUserConsent(
            explicitlyOptedIn: true,
            requestScopedApproval: true,
            approvedMessageID: remoteAllowedSnapshot.id
        )

        XCTAssertTrue(policy.requiresExplicitUserOptIn)
        XCTAssertTrue(policy.requiresBackendMediatedProxy)
        XCTAssertFalse(policy.allowsDirectProviderAccess)
        XCTAssertFalse(policy.canOrchestrateRemoteProcessing(for: localOnlySnapshot, consent: consent))
        XCTAssertTrue(policy.canOrchestrateRemoteProcessing(for: remoteAllowedSnapshot, consent: consent))
        XCTAssertFalse(
            policy.canOrchestrateRemoteProcessing(
                for: remoteAllowedSnapshot,
                consent: RemoteAIUserConsent(
                    explicitlyOptedIn: true,
                    requestScopedApproval: false,
                    approvedMessageID: remoteAllowedSnapshot.id
                )
            )
        )
    }

    func testLocalAIRuntimeBoundaryAcceptsOnlyProviderAgnosticSnapshots() {
        let runtimeBoundary = LocalAIRuntimeBoundary()
        let snapshot = MailMessageSnapshot(
            id: MailMessageID("message-1"),
            accountID: MailAccountID("account-1"),
            threadID: MailThreadID("thread-1"),
            receivedAt: Date(timeIntervalSince1970: 1_714_000_000),
            trustMetadata: TrustMetadata(source: .localCache, remoteProcessingAllowed: false)
        )

        XCTAssertTrue(runtimeBoundary.accepts(snapshot))
    }
}
