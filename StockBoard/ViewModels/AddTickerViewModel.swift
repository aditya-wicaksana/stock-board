import Foundation
import Combine

@MainActor
final class AddTickerViewModel: ObservableObject {
    @Published var searchText = ""
    @Published var results: [FinnhubSymbol] = []
    @Published var isSearching = false

    private let client = FinnhubAPIClient.shared
    private let store = PortfolioStore.shared
    private var searchTask: Task<Void, Never>?
    private var cancellables = Set<AnyCancellable>()

    init() {
        $searchText
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] query in
                self?.performSearch(query: query)
            }
            .store(in: &cancellables)
    }

    private func performSearch(query: String) {
        searchTask?.cancel()

        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.count >= 1, store.hasAPIKey else {
            results = []
            isSearching = false
            return
        }

        isSearching = true
        searchTask = Task { [weak self] in
            guard let self else { return }
            do {
                let symbols = try await client.searchSymbols(query: trimmed, apiKey: store.apiKey)
                guard !Task.isCancelled else { return }
                self.results = symbols
            } catch {
                guard !Task.isCancelled else { return }
                self.results = []
            }
            self.isSearching = false
        }
    }
}
