import XCTest

#if canImport(AskErnest)
@testable import AskErnest
#elseif canImport(AskErnestMac)
@testable import AskErnestMac
#endif

final class IMAPMailHarnessIntegrationTests: XCTestCase {
    func testNetworkIMAPAuthenticatorCanAuthenticateAgainstGreenMailHarness() throws {
        let configuration = try HarnessConfiguration.fromEnvironment()
        let certificateDER = try Data(contentsOf: configuration.certificateURL)
        let authenticator = NetworkIMAPAuthenticator(
            timeout: 5,
            tlsConfiguration: .allowPinnedCertificateForLocalHarness(certificateDER)
        )

        try authenticator.authenticate(
            host: configuration.host,
            port: configuration.port,
            username: configuration.username,
            password: SecretValue(configuration.password)
        )
    }
}

private struct HarnessConfiguration {
    let host: String
    let port: Int
    let username: String
    let password: String
    let certificateURL: URL

    static func fromEnvironment(
        _ environment: [String: String] = ProcessInfo.processInfo.environment
    ) throws -> HarnessConfiguration {
        guard environment["ASK_ERNEST_IMAP_HARNESS"] == "1" else {
            throw XCTSkip("Set ASK_ERNEST_IMAP_HARNESS=1 after starting Scripts/MailHarness/mail_harness.py.")
        }

        let host = environment["ASK_ERNEST_IMAP_HOST"] ?? "127.0.0.1"
        let port = Int(environment["ASK_ERNEST_IMAP_PORT"] ?? "3993") ?? 3993
        let username = environment["ASK_ERNEST_IMAP_USERNAME"] ?? "test1"
        let password = environment["ASK_ERNEST_IMAP_PASSWORD"] ?? "pwd1"
        let certificatePath = environment["ASK_ERNEST_IMAP_HARNESS_CERT_DER_PATH"]
            ?? "\(FileManager.default.currentDirectoryPath)/.mail-harness/greenmail-imaps.der"

        return HarnessConfiguration(
            host: host,
            port: port,
            username: username,
            password: password,
            certificateURL: URL(fileURLWithPath: certificatePath)
        )
    }
}
