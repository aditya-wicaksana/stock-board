import SwiftUI
import WidgetKit

@main
struct StockBoardApp: App {
    @StateObject private var store = PortfolioStore.shared

    var body: some Scene {
        WindowGroup {
            StockListView()
                .environmentObject(store)
                .onChange(of: store.tickers) { _, _ in
                    WidgetCenter.shared.reloadAllTimelines()
                }
        }
    }
}
