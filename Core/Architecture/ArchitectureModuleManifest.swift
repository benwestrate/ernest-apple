import Foundation

struct ArchitectureModuleManifest: Equatable {
    let appShellPath: String
    let featurePaths: [String]
    let corePaths: [String]
    let integrationPaths: [String]
    let testPaths: [String]

    static let baseline = ArchitectureModuleManifest(
        appShellPath: "Apps/AskErnestApp",
        featurePaths: [
            "Features/Onboarding",
            "Features/Agents",
            "Features/TriageDashboard"
        ],
        corePaths: [
            "Core/MailDomain",
            "Core/Persistence",
            "Core/SecurityEncryption",
            "Core/ProviderSync",
            "Core/AIAgentRuntime",
            "Core/AuditTrust",
            "Core/SharedUI"
        ],
        integrationPaths: [
            "Integrations/GmailProvider",
            "Integrations/OutlookProvider",
            "Integrations/IMAPProvider"
        ],
        testPaths: [
            "Tests/AppShellTests",
            "Tests/CoreTests",
            "Tests/IntegrationTests",
            "Tests/TriageDashboardTests",
            "Tests/UITests"
        ]
    )
}
