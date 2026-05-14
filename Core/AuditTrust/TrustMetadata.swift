import Foundation

struct TrustMetadata: Equatable {
    let source: TrustMetadataSource
    let remoteProcessingAllowed: Bool
}

enum TrustMetadataSource: String, Equatable {
    case localCache
    case providerSync
    case userAction
    case aiRuntime
}
