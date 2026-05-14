import Foundation

struct RemoteAIUserConsent: Equatable {
    let explicitlyOptedIn: Bool
    let requestScopedApproval: Bool
    let approvedMessageID: MailMessageID
}

struct RemoteAIOrchestrationPolicy: Equatable {
    let requiresExplicitUserOptIn: Bool
    let requiresBackendMediatedProxy: Bool
    let allowsDirectProviderAccess: Bool

    static let localFirstDefault = RemoteAIOrchestrationPolicy(
        requiresExplicitUserOptIn: true,
        requiresBackendMediatedProxy: true,
        allowsDirectProviderAccess: false
    )

    func canOrchestrateRemoteProcessing(
        for message: MailMessageSnapshot,
        consent: RemoteAIUserConsent
    ) -> Bool {
        requiresExplicitUserOptIn
            && requiresBackendMediatedProxy
            && allowsDirectProviderAccess == false
            && message.trustMetadata.remoteProcessingAllowed
            && consent.explicitlyOptedIn
            && consent.requestScopedApproval
            && consent.approvedMessageID == message.id
    }
}
