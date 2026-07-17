import XCTest

#if canImport(AskErnest)
@testable import AskErnest
#elseif canImport(AskErnestMac)
@testable import AskErnestMac
#endif

final class ArchitectureModuleManifestTests: XCTestCase {
    func testBaselineManifestCoversRequiredStoryBoundaries() {
        let manifest = ArchitectureModuleManifest.baseline

        XCTAssertEqual(manifest.appShellPath, "Apps/AskErnestApp")
        XCTAssertTrue(manifest.featurePaths.contains("Features/Onboarding"))
        XCTAssertTrue(manifest.featurePaths.contains("Features/Agents"))
        XCTAssertTrue(manifest.featurePaths.contains("Features/TriageDashboard"))
        XCTAssertTrue(manifest.corePaths.contains("Core/MailDomain"))
        XCTAssertTrue(manifest.corePaths.contains("Core/Persistence"))
        XCTAssertTrue(manifest.corePaths.contains("Core/SecurityEncryption"))
        XCTAssertTrue(manifest.corePaths.contains("Core/ProviderSync"))
        XCTAssertTrue(manifest.corePaths.contains("Core/AIAgentRuntime"))
        XCTAssertTrue(manifest.corePaths.contains("Core/AuditTrust"))
        XCTAssertTrue(manifest.corePaths.contains("Core/SharedUI"))
        XCTAssertTrue(manifest.integrationPaths.contains("Integrations/GmailProvider"))
        XCTAssertTrue(manifest.integrationPaths.contains("Integrations/OutlookProvider"))
        XCTAssertTrue(manifest.integrationPaths.contains("Integrations/IMAPProvider"))
        XCTAssertTrue(manifest.testPaths.contains("Tests/CoreTests"))
        XCTAssertTrue(manifest.testPaths.contains("Tests/IntegrationTests"))
        XCTAssertTrue(manifest.testPaths.contains("Tests/TriageDashboardTests"))
        XCTAssertTrue(manifest.testPaths.contains("Tests/UITests"))
    }
}
