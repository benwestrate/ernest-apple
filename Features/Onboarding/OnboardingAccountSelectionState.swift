import Foundation

struct OnboardingAccountType: Equatable, Identifiable, Sendable {
    let provider: MailProvider
    let displayName: String
    let connectionExplanation: String
    let requiredConnectionDetails: [OnboardingConnectionField]

    var id: MailProvider {
        provider
    }
}

struct OnboardingAccountSelectionState: Equatable, Sendable {
    let supportedAccountTypes: [OnboardingAccountType]

    static let `default` = OnboardingAccountSelectionState(
        supportedAccountTypes: [
            OnboardingAccountType(
                provider: .imap,
                displayName: "IMAP",
                connectionExplanation: "Connect with your mail server address, TLS port 993, username, and password.",
                requiredConnectionDetails: [.emailAddress, .incomingServer, .port, .username, .password]
            ),
            OnboardingAccountType(
                provider: .gmail,
                displayName: "Gmail",
                connectionExplanation: "Connect with Google authorization. Ask Ernest stores account tokens securely and never shows them in setup.",
                requiredConnectionDetails: []
            ),
            OnboardingAccountType(
                provider: .outlook,
                displayName: "Outlook",
                connectionExplanation: "Microsoft sign-in will be added in a separate provider flow.",
                requiredConnectionDetails: []
            )
        ]
    )
}
