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
        XCTAssertTrue(configuration.reservedRoutes.contains(.macWorkspace))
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
