import SwiftUI
import SwiftData

@main
struct AskErnestApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(AskErnestModelContainerFactory.productionContainer)
    }
}
