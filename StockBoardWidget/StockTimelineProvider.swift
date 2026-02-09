import WidgetKit

struct StockTimelineProvider: TimelineProvider {
    private let store = PortfolioStore.shared
    private let client = FinnhubAPIClient.shared

    func placeholder(in context: Context) -> StockWidgetEntry {
        StockWidgetEntry.placeholder
    }

    func getSnapshot(in context: Context, completion: @escaping (StockWidgetEntry) -> Void) {
        if context.isPreview {
            completion(StockWidgetEntry.placeholder)
            return
        }

        Task {
            let entry = await fetchEntry()
            completion(entry)
        }
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<StockWidgetEntry>) -> Void) {
        Task {
            let entry = await fetchEntry()
            let session = MarketSessionDetector.currentSession()
            let refreshMinutes = session.widgetRefreshMinutes
            let nextUpdate = Calendar.current.date(
                byAdding: .minute,
                value: refreshMinutes,
                to: entry.date
            ) ?? entry.date.addingTimeInterval(TimeInterval(refreshMinutes * 60))

            let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
            completion(timeline)
        }
    }

    private func fetchEntry() async -> StockWidgetEntry {
        let symbols = store.tickers.map(\.symbol)
        let session = MarketSessionDetector.currentSession()

        guard !symbols.isEmpty, store.hasAPIKey else {
            return StockWidgetEntry(date: .now, quotes: [], session: session)
        }

        let quotes = await client.fetchQuotes(symbols: symbols, apiKey: store.apiKey)
        return StockWidgetEntry(date: .now, quotes: quotes, session: session)
    }
}
