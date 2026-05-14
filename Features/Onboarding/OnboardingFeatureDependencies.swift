import Foundation

struct OnboardingFeatureDependencies {
    let accountRepository: MailAccountRepository
    let auditRecorder: AuditTrustRecording

    var usesCoreMailDomainContract: Bool {
        accountRepository.usesMailDomainModels
    }

    var usesAuditTrustContract: Bool {
        auditRecorder.recordsTrustEvents
    }

    var exposesProviderSpecificImplementation: Bool {
        false
    }
}
