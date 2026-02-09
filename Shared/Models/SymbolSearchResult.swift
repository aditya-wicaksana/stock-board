import Foundation

/// Raw Finnhub /search response
struct FinnhubSearchResponse: Codable {
    let count: Int
    let result: [FinnhubSymbol]
}

struct FinnhubSymbol: Codable, Identifiable {
    let description: String
    let displaySymbol: String
    let symbol: String
    let type: String

    var id: String { symbol }
}
