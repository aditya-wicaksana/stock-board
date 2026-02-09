import WidgetKit

struct StockWidgetEntry: TimelineEntry {
    let date: Date
    let quotes: [StockQuote]
    let session: MarketSession

    static let placeholder = StockWidgetEntry(
        date: .now,
        quotes: [
            StockQuote(symbol: "AAPL", currentPrice: 175.50, change: 2.35, changePercent: 1.36),
            StockQuote(symbol: "MSFT", currentPrice: 378.91, change: -1.24, changePercent: -0.33),
            StockQuote(symbol: "GOOGL", currentPrice: 141.80, change: 0.95, changePercent: 0.67),
            StockQuote(symbol: "AMZN", currentPrice: 178.25, change: 3.12, changePercent: 1.78),
            StockQuote(symbol: "TSLA", currentPrice: 248.42, change: -5.30, changePercent: -2.09),
            StockQuote(symbol: "NVDA", currentPrice: 875.30, change: 12.45, changePercent: 1.44),
        ],
        session: .regular
    )

    static let empty = StockWidgetEntry(
        date: .now,
        quotes: [],
        session: .closed
    )
}
