import Foundation
import Combine

final class PortfolioStore: ObservableObject {
    static let shared = PortfolioStore()

    @Published var tickers: [PortfolioTicker] = []
    @Published var apiKey: String = ""

    private let defaults: UserDefaults

    private init() {
        defaults = UserDefaults(suiteName: Constants.appGroupID) ?? .standard
        loadTickers()
        loadAPIKey()
    }

    // MARK: - Tickers

    private func loadTickers() {
        guard let data = defaults.data(forKey: Constants.tickersKey),
              let decoded = try? JSONDecoder().decode([PortfolioTicker].self, from: data) else {
            return
        }
        tickers = decoded.sorted { $0.sortOrder < $1.sortOrder }
    }

    private func saveTickers() {
        let data = try? JSONEncoder().encode(tickers)
        defaults.set(data, forKey: Constants.tickersKey)
    }

    func addTicker(_ ticker: PortfolioTicker) {
        guard tickers.count < Constants.maxTickers,
              !tickers.contains(where: { $0.symbol == ticker.symbol }) else { return }
        var newTicker = ticker
        newTicker.sortOrder = tickers.count
        tickers.append(newTicker)
        saveTickers()
    }

    func removeTicker(at offsets: IndexSet) {
        tickers.remove(atOffsets: offsets)
        reindex()
        saveTickers()
    }

    func removeTicker(symbol: String) {
        tickers.removeAll { $0.symbol == symbol }
        reindex()
        saveTickers()
    }

    func moveTicker(from source: IndexSet, to destination: Int) {
        tickers.move(fromOffsets: source, toOffset: destination)
        reindex()
        saveTickers()
    }

    private func reindex() {
        for i in tickers.indices {
            tickers[i].sortOrder = i
        }
    }

    var canAddMore: Bool {
        tickers.count < Constants.maxTickers
    }

    // MARK: - API Key

    private func loadAPIKey() {
        apiKey = defaults.string(forKey: Constants.apiKeyKey) ?? ""
    }

    func saveAPIKey(_ key: String) {
        apiKey = key
        defaults.set(key, forKey: Constants.apiKeyKey)
    }

    var hasAPIKey: Bool {
        !apiKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
