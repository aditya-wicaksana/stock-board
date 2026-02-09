import Foundation

struct PortfolioTicker: Codable, Identifiable, Equatable, Hashable {
    let symbol: String
    let name: String
    var sortOrder: Int

    var id: String { symbol }

    init(symbol: String, name: String, sortOrder: Int = 0) {
        self.symbol = symbol.uppercased()
        self.name = name
        self.sortOrder = sortOrder
    }
}
