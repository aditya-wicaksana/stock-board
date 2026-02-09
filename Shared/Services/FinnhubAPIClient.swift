import Foundation

actor FinnhubAPIClient {
    static let shared = FinnhubAPIClient()

    private let session: URLSession

    private init() {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 10
        session = URLSession(configuration: config)
    }

    // MARK: - Quote

    func fetchQuote(symbol: String, apiKey: String) async throws -> StockQuote {
        guard let url = URL(string: "\(Constants.finnhubBaseURL)/quote?symbol=\(symbol)&token=\(apiKey)") else {
            throw FinnhubError.invalidURL
        }

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw FinnhubError.invalidResponse
        }

        guard httpResponse.statusCode == 200 else {
            if httpResponse.statusCode == 429 {
                throw FinnhubError.rateLimited
            }
            throw FinnhubError.httpError(httpResponse.statusCode)
        }

        let dto = try JSONDecoder().decode(FinnhubQuoteResponse.self, from: data)

        // Finnhub returns all zeros for invalid symbols
        guard dto.c > 0 else {
            throw FinnhubError.invalidSymbol
        }

        return StockQuote(symbol: symbol, response: dto)
    }

    func fetchQuotes(symbols: [String], apiKey: String) async -> [StockQuote] {
        await withTaskGroup(of: StockQuote?.self, returning: [StockQuote].self) { group in
            for symbol in symbols {
                group.addTask {
                    try? await self.fetchQuote(symbol: symbol, apiKey: apiKey)
                }
            }

            var quotes: [StockQuote] = []
            for await result in group {
                if let quote = result {
                    quotes.append(quote)
                }
            }

            // Return in the same order as the input symbols
            return symbols.compactMap { symbol in
                quotes.first { $0.symbol == symbol }
            }
        }
    }

    // MARK: - Search

    func searchSymbols(query: String, apiKey: String) async throws -> [FinnhubSymbol] {
        guard let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "\(Constants.finnhubBaseURL)/search?q=\(encodedQuery)&token=\(apiKey)") else {
            throw FinnhubError.invalidURL
        }

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw FinnhubError.invalidResponse
        }

        let searchResponse = try JSONDecoder().decode(FinnhubSearchResponse.self, from: data)
        // Filter to common stock types
        return searchResponse.result.filter { symbol in
            ["Common Stock", "ETP", "ETF"].contains(symbol.type) ||
            symbol.type.isEmpty
        }
    }
}

enum FinnhubError: LocalizedError {
    case invalidURL
    case invalidResponse
    case httpError(Int)
    case rateLimited
    case invalidSymbol

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Invalid URL"
        case .invalidResponse: return "Invalid response from server"
        case .httpError(let code): return "Server error (\(code))"
        case .rateLimited: return "Rate limit exceeded. Please wait a moment."
        case .invalidSymbol: return "Invalid or unknown symbol"
        }
    }
}
