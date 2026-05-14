import Foundation

enum AppPlatform: Equatable {
    case phone
    case mac

    static var current: AppPlatform {
        #if os(macOS)
        return .mac
        #else
        return .phone
        #endif
    }

    static func currentNavigationStyle(for platform: AppPlatform = current) -> AppNavigationStyle {
        switch platform {
        case .phone:
            return .stack
        case .mac:
            return .sidebar
        }
    }
}

enum AppNavigationStyle: Equatable {
    case stack
    case sidebar
}
