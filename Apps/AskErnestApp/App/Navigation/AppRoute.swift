import Foundation

enum AppRoute: Hashable {
    case onboarding
    case triage
    case search
    case compose
    case macWorkspace

    var title: String {
        switch self {
        case .onboarding:
            return "Ask Ernest"
        case .triage:
            return "Triage"
        case .search:
            return "Search"
        case .compose:
            return "Compose"
        case .macWorkspace:
            return "Workspace"
        }
    }

    var systemImage: String {
        switch self {
        case .onboarding:
            return "tray.full"
        case .triage:
            return "tray.full"
        case .search:
            return "magnifyingglass"
        case .compose:
            return "square.and.pencil"
        case .macWorkspace:
            return "rectangle.split.3x1"
        }
    }
}
