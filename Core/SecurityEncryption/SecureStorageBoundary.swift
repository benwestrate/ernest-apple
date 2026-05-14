import Foundation

struct SecureStorageBoundary: Equatable {
    let routesSecretsThroughKeychain: Bool
    let permitsPlaintextMailStorage: Bool

    static let localFirstDefault = SecureStorageBoundary(
        routesSecretsThroughKeychain: true,
        permitsPlaintextMailStorage: false
    )
}
