import Foundation

enum Constants {
    static let appGroupID = "group.com.adityawicaksana.stockboard"
    static let finnhubBaseURL = "https://finnhub.io/api/v1"
    static let maxTickers = 6

    // UserDefaults keys
    static let tickersKey = "portfolio_tickers"
    static let apiKeyKey = "finnhub_api_key"

    // Refresh intervals (seconds) for the main app
    static let regularRefreshInterval: TimeInterval = 15
    static let extendedRefreshInterval: TimeInterval = 30
    static let closedRefreshInterval: TimeInterval = 300 // 5 minutes

    // Widget refresh intervals (minutes)
    static let widgetRegularMinutes: Int = 15
    static let widgetExtendedMinutes: Int = 30
    static let widgetClosedMinutes: Int = 60
}
