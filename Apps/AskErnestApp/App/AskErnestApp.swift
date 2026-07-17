import SwiftUI
import SwiftData

@main
struct AskErnestApp: App {
    var body: some Scene {
        WindowGroup {
            configuredRootView
        }
        .modelContainer(AskErnestModelContainerFactory.productionContainer)
    }

    @ViewBuilder
    private var configuredRootView: some View {
        #if DEBUG
        let runtimeConfiguration = AppUITestRuntimeConfiguration.fromArguments()
        RootView(
            configuration: runtimeConfiguration.shellConfiguration,
            makeTriageDashboardDataSource: {
                runtimeConfiguration.makeTriageDashboardDataSource()
            }
        )
        #else
        RootView()
        #endif
    }
}
