import Foundation

struct OnboardingFeatureDependencies {
    let accountRepository: MailAccountRepository
    let agentConfigurationRepository: AgentConfigurationRepository
    let auditRecorder: AuditTrustRecording

    var usesCoreMailDomainContract: Bool {
        accountRepository.usesMailDomainModels
    }

    var usesAgentConfigurationBoundary: Bool {
        agentConfigurationRepository.usesAgentConfigurationBoundary
    }

    var usesAuditTrustContract: Bool {
        auditRecorder.recordsTrustEvents
    }

    var exposesProviderSpecificImplementation: Bool {
        false
    }
}
