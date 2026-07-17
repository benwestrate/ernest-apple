import XCTest
import SwiftUI

#if canImport(AskErnest)
import UIKit
@testable import AskErnest
#elseif canImport(AskErnestMac)
import AppKit
@testable import AskErnestMac
#endif

final class AskErnestAppShellTests: XCTestCase {
    func testShellConfigurationUsesSharedProductIdentityAndInitialOnboardingRoute() {
        let configuration = AppShellConfiguration.initial

        XCTAssertEqual(configuration.productName, "Ask Ernest")
        XCTAssertEqual(configuration.initialRoute, .onboarding)
        XCTAssertTrue(configuration.reservedRoutes.contains(.triage))
        XCTAssertTrue(configuration.reservedRoutes.contains(.search))
        XCTAssertTrue(configuration.reservedRoutes.contains(.compose))
        XCTAssertTrue(configuration.reservedRoutes.contains(.macWorkspace))
    }

    func testCompletedOnboardingRoutesToTriageDashboard() {
        var state = AppNavigationState(initialRoute: .onboarding)

        XCTAssertTrue(state.isOnboarding)

        state.completeOnboarding()

        XCTAssertEqual(state.selectedRoute, .triage)
        XCTAssertFalse(state.isOnboarding)
    }

    func testPersistedAccountRestoresPhoneOnboardingToTriage() {
        var state = AppNavigationState(initialRoute: .onboarding)

        state.restoreOnboardingCompletionIfNeeded(hasPersistedAccount: true)

        XCTAssertEqual(state.selectedRoute, .triage)
    }

    func testMissingPersistedAccountKeepsOnboardingRoute() {
        var state = AppNavigationState(initialRoute: .onboarding)

        state.restoreOnboardingCompletionIfNeeded(hasPersistedAccount: false)

        XCTAssertEqual(state.selectedRoute, .onboarding)
    }

    func testPersistedAccountDoesNotOverrideAnExplicitRoute() {
        var state = AppNavigationState(initialRoute: .triage)

        state.restoreOnboardingCompletionIfNeeded(hasPersistedAccount: true)

        XCTAssertEqual(state.selectedRoute, .triage)
    }

    func testPhonePrimaryRoutesExposeLockedTabIdentity() {
        XCTAssertEqual(AppRoute.triage.title, "Triage")
        XCTAssertEqual(AppRoute.triage.systemImage, "tray.full")
        XCTAssertEqual(AppRoute.search.title, "Search")
        XCTAssertEqual(AppRoute.search.systemImage, "magnifyingglass")
        XCTAssertEqual(AppRoute.compose.title, "Compose")
        XCTAssertEqual(AppRoute.compose.systemImage, "square.and.pencil")
    }

    func testUITestRuntimeRequiresExplicitKnownLaunchScenario() throws {
        #if DEBUG
        let defaultConfiguration = AppUITestRuntimeConfiguration.fromArguments([])
        let unknownConfiguration = AppUITestRuntimeConfiguration.fromArguments([
            "--ask-ernest-ui-test-scenario=unknown"
        ])
        let populatedConfiguration = AppUITestRuntimeConfiguration.fromArguments([
            "--ask-ernest-ui-test-scenario=completed-onboarding-populated"
        ])

        XCTAssertNil(defaultConfiguration.scenario)
        XCTAssertEqual(defaultConfiguration.shellConfiguration.initialRoute, .onboarding)
        XCTAssertNil(unknownConfiguration.scenario)
        XCTAssertEqual(unknownConfiguration.shellConfiguration.initialRoute, .onboarding)
        XCTAssertEqual(populatedConfiguration.scenario, .completedOnboardingPopulated)
        XCTAssertEqual(populatedConfiguration.shellConfiguration.initialRoute, .triage)
        #else
        throw XCTSkip("UI test runtime configuration is debug-only.")
        #endif
    }

    func testPlatformNavigationStylesRespectNativePresentation() {
        XCTAssertEqual(AppPlatform.currentNavigationStyle(for: .phone), .stack)
        XCTAssertEqual(AppPlatform.currentNavigationStyle(for: .mac), .sidebar)
    }

    func testRootShellExposesBaselineAccessibilityMetadata() {
        let configuration = AppShellConfiguration.initial

        XCTAssertEqual(configuration.accessibilityLabel, "Ask Ernest app shell")
        XCTAssertFalse(configuration.allowsMotionDependentNavigation)
    }

    func testIOSInfoPlistDeclaresNativeLaunchScreenForFullHeightPhones() throws {
        let plistURL = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appending(path: "Config/AskErnestInfo.plist")
        let data = try Data(contentsOf: plistURL)
        let plist = try XCTUnwrap(
            PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any]
        )

        XCTAssertNotNil(plist["UILaunchScreen"] as? [String: Any])
    }

    func testDebugIMAPHarnessConfigurationRequiresExplicitEnvironmentOptIn() throws {
        #if DEBUG
        let disabled = IMAPHarnessRuntimeConfiguration.fromEnvironment([:])

        XCTAssertFalse(disabled.isEnabled)
        XCTAssertNil(disabled.tlsConfiguration())
        #else
        throw XCTSkip("Harness runtime configuration is debug-only.")
        #endif
    }

    func testDebugIMAPHarnessConfigurationPinsGeneratedCertificateWhenEnabled() throws {
        #if DEBUG
        let configuration = IMAPHarnessRuntimeConfiguration.fromEnvironment([
            "ASK_ERNEST_IMAP_HARNESS": "1",
            "ASK_ERNEST_IMAP_HARNESS_CERT_DER_BASE64": Data([0x01, 0x02, 0x03]).base64EncodedString()
        ])

        XCTAssertTrue(configuration.isEnabled)
        XCTAssertNotNil(configuration.tlsConfiguration())
        #else
        throw XCTSkip("Harness runtime configuration is debug-only.")
        #endif
    }

    func testDebugIMAPHarnessConfigurationKeepsFilePathFallbackForTests() throws {
        #if DEBUG
        let certificateURL = FileManager.default.temporaryDirectory
            .appending(path: "ask-ernest-test-greenmail.der")
        try Data([0x01, 0x02, 0x03]).write(to: certificateURL)
        defer {
            try? FileManager.default.removeItem(at: certificateURL)
        }

        let configuration = IMAPHarnessRuntimeConfiguration.fromEnvironment([
            "ASK_ERNEST_IMAP_HARNESS": "1",
            "ASK_ERNEST_IMAP_HARNESS_CERT_DER_PATH": certificateURL.path
        ])

        XCTAssertNotNil(configuration.tlsConfiguration())
        #else
        throw XCTSkip("Harness runtime configuration is debug-only.")
        #endif
    }

    func testDebugIMAPHarnessConfigurationAcceptsSimulatorChildEnvironmentNames() throws {
        #if DEBUG
        let configuration = IMAPHarnessRuntimeConfiguration.fromEnvironment([
            "SIMCTL_CHILD_ASK_ERNEST_IMAP_HARNESS": "1",
            "SIMCTL_CHILD_ASK_ERNEST_IMAP_HARNESS_CERT_DER_BASE64": Data([0x01, 0x02, 0x03]).base64EncodedString()
        ])

        XCTAssertTrue(configuration.isEnabled)
        XCTAssertNotNil(configuration.tlsConfiguration())
        #else
        throw XCTSkip("Harness runtime configuration is debug-only.")
        #endif
    }

    func testDebugIMAPHarnessConfigurationProvidesManualEntryDefaults() throws {
        #if DEBUG
        let configuration = IMAPHarnessRuntimeConfiguration.fromEnvironment([
            "ASK_ERNEST_IMAP_HARNESS": "1",
            "ASK_ERNEST_IMAP_EMAIL": "test1@localhost",
            "ASK_ERNEST_IMAP_HOST": "127.0.0.1",
            "ASK_ERNEST_IMAP_PORT": "3993",
            "ASK_ERNEST_IMAP_USERNAME": "test1",
            "ASK_ERNEST_IMAP_PASSWORD": "pwd1"
        ])

        let form = try XCTUnwrap(configuration.manualEntryForm())
        XCTAssertEqual(form.emailAddress, "test1@localhost")
        XCTAssertEqual(form.incomingServer, "127.0.0.1")
        XCTAssertEqual(form.port, 3993)
        XCTAssertEqual(form.username, "test1")
        XCTAssertEqual(form.password, SecretValue("pwd1"))
        #else
        throw XCTSkip("Harness runtime configuration is debug-only.")
        #endif
    }

    func testDebugIMAPHarnessConfigurationAcceptsLaunchArguments() throws {
        #if DEBUG
        let configuration = IMAPHarnessRuntimeConfiguration.fromProcessInfo(
            arguments: [
                "--ask-ernest-imap-harness=1",
                "--ask-ernest-imap-email=test1@localhost",
                "--ask-ernest-imap-host=127.0.0.1",
                "--ask-ernest-imap-port=3993",
                "--ask-ernest-imap-username=test1",
                "--ask-ernest-imap-password=pwd1",
                "--ask-ernest-imap-harness-cert-der-base64=\(Data([0x01, 0x02, 0x03]).base64EncodedString())"
            ],
            environment: [:]
        )

        XCTAssertTrue(configuration.isEnabled)
        XCTAssertNotNil(configuration.tlsConfiguration())
        XCTAssertEqual(configuration.manualEntryForm()?.incomingServer, "127.0.0.1")
        XCTAssertEqual(configuration.manualEntryForm()?.port, 3993)
        #else
        throw XCTSkip("Harness runtime configuration is debug-only.")
        #endif
    }

    func testPhoneRootShellCanBeHosted() {
        let rootView = RootView(configuration: .initial, platform: .phone)

        #if os(iOS)
        let host = UIHostingController(rootView: rootView)
        XCTAssertNotNil(host.view)
        #else
        XCTAssertNotNil(rootView)
        #endif
    }

    func testMacRootShellCanBeHosted() {
        let rootView = RootView(configuration: .initial, platform: .mac)

        #if os(macOS)
        let host = NSHostingController(rootView: rootView)
        XCTAssertNotNil(host.view)
        #else
        XCTAssertNotNil(rootView)
        #endif
    }
}
