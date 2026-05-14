import Foundation

struct SharedUIBoundary: Equatable {
    let path: String

    static let baseline = SharedUIBoundary(path: "Core/SharedUI")
}
