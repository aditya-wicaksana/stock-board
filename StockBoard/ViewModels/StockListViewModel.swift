import Foundation
import Combine

@MainActor
final class StockListViewModel: ObservableObject {
    @Published var quotes: [StockQuote] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var currentSession: MarketSession = .closed

    private let store = PortfolioStore.shared
    private let client = FinnhubAPIClient.shared
    private var refreshTask: Task<Void, Never>?
    private var cancellables = Set<AnyCancellable>()

    init() {
        store.$tickers
            .receive(on: RunLoop.main)
            .sink { [weak self] _ in
                Task { [weak self] in
                    await self?.refreshQuotes()
                }
            }
            .store(in: &cancellables)
    }

    func startAutoRefresh() {
        refreshTask?.cancel()
        refreshTask = Task { [weak self] in
            while !Task.isCancelled {
                guard let self else { return }
                self.currentSession = MarketSessionDetector.currentSession()
                await self.refreshQuotes()
                let interval = self.currentSession.refreshInterval
                try? await Task.sleep(for: .seconds(interval))
            }
        }
    }

    func stopAutoRefresh() {
        refreshTask?.cancel()
        refreshTask = nil
    }

    func refreshQuotes() async {
        let symbols = store.tickers.map(\.symbol)
        guard !symbols.isEmpty, store.hasAPIKey else {
            quotes = []
            return
        }

        isLoading = true
        errorMessage = nil

        let fetched = await client.fetchQuotes(symbols: symbols, apiKey: store.apiKey)

        isLoading = false

        if fetched.isEmpty && !symbols.isEmpty {
            errorMessage = "Failed to fetch quotes. Check your API key."
        } else {
            quotes = fetched
            currentSession = MarketSessionDetector.currentSession()
        }
    }
}
