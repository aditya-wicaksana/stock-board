import Foundation
import SwiftUI

/// Raw Finnhub /quote response
struct FinnhubQuoteResponse: Codable {
    let c: Double   // Current price
    let d: Double?  // Change
    let dp: Double? // Percent change
    let h: Double   // High price of the day
    let l: Double   // Low price of the day
    let o: Double   // Open price of the day
    let pc: Double  // Previous close price
    let t: Int      // Timestamp
}

/// Domain model used by the app and widget
struct StockQuote: Codable, Identifiable {
    let symbol: String
    let currentPrice: Double
    let change: Double
    let changePercent: Double
    let highPrice: Double
    let lowPrice: Double
    let openPrice: Double
    let previousClose: Double
    let timestamp: Date

    var id: String { symbol }

    var formattedPrice: String {
        String(format: "$%.2f", currentPrice)
    }

    var formattedChange: String {
        let sign = change >= 0 ? "+" : ""
        return String(format: "%@%.2f", sign, change)
    }

    var formattedChangePercent: String {
        let sign = changePercent >= 0 ? "+" : ""
        return String(format: "%@%.2f%%", sign, changePercent)
    }

    var isPositive: Bool {
        change >= 0
    }

    var changeColor: Color {
        if change > 0 { return .green }
        if change < 0 { return .red }
        return .secondary
    }

    init(symbol: String, response: FinnhubQuoteResponse) {
        self.symbol = symbol
        self.currentPrice = response.c
        self.change = response.d ?? 0
        self.changePercent = response.dp ?? 0
        self.highPrice = response.h
        self.lowPrice = response.l
        self.openPrice = response.o
        self.previousClose = response.pc
        self.timestamp = Date(timeIntervalSince1970: TimeInterval(response.t))
    }

    init(symbol: String, currentPrice: Double, change: Double, changePercent: Double,
         highPrice: Double = 0, lowPrice: Double = 0, openPrice: Double = 0,
         previousClose: Double = 0, timestamp: Date = .now) {
        self.symbol = symbol
        self.currentPrice = currentPrice
        self.change = change
        self.changePercent = changePercent
        self.highPrice = highPrice
        self.lowPrice = lowPrice
        self.openPrice = openPrice
        self.previousClose = previousClose
        self.timestamp = timestamp
    }

    static let placeholder = StockQuote(
        symbol: "AAPL",
        currentPrice: 175.50,
        change: 2.35,
        changePercent: 1.36
    )
}
