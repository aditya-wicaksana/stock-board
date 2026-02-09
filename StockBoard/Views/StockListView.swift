import SwiftUI

struct StockListView: View {
    @EnvironmentObject private var store: PortfolioStore
    @StateObject private var viewModel = StockListViewModel()
    @State private var showingAddTicker = false
    @State private var showingSettings = false

    var body: some View {
        NavigationStack {
            Group {
                if !store.hasAPIKey {
                    apiKeyPrompt
                } else if store.tickers.isEmpty {
                    emptyState
                } else {
                    stockList
                }
            }
            .navigationTitle("StockBoard")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        showingSettings = true
                    } label: {
                        Image(systemName: "gearshape")
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    if store.hasAPIKey {
                        Button {
                            showingAddTicker = true
                        } label: {
                            Image(systemName: "plus")
                        }
                        .disabled(!store.canAddMore)
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    if !store.tickers.isEmpty {
                        EditButton()
                    }
                }
            }
            .sheet(isPresented: $showingAddTicker) {
                AddTickerView()
            }
            .sheet(isPresented: $showingSettings) {
                SettingsView()
            }
            .onAppear {
                viewModel.startAutoRefresh()
            }
            .onDisappear {
                viewModel.stopAutoRefresh()
            }
        }
    }

    private var stockList: some View {
        List {
            Section {
                ForEach(store.tickers) { ticker in
                    let quote = viewModel.quotes.first { $0.symbol == ticker.symbol }
                    StockRowView(ticker: ticker, quote: quote)
                }
                .onDelete { offsets in
                    store.removeTicker(at: offsets)
                }
                .onMove { source, destination in
                    store.moveTicker(from: source, to: destination)
                }
            } header: {
                SessionBadgeView(session: viewModel.currentSession)
                    .textCase(nil)
            }

            if let error = viewModel.errorMessage {
                Section {
                    Text(error)
                        .foregroundStyle(.red)
                        .font(.caption)
                }
            }
        }
        .refreshable {
            await viewModel.refreshQuotes()
        }
    }

    private var emptyState: some View {
        ContentUnavailableView {
            Label("No Stocks", systemImage: "chart.line.uptrend.xyaxis")
        } description: {
            Text("Tap + to add up to \(Constants.maxTickers) stocks to track.")
        } actions: {
            Button("Add Stock") {
                showingAddTicker = true
            }
            .buttonStyle(.borderedProminent)
        }
    }

    private var apiKeyPrompt: some View {
        ContentUnavailableView {
            Label("API Key Required", systemImage: "key")
        } description: {
            Text("Enter your Finnhub API key in Settings to get started.")
        } actions: {
            Button("Open Settings") {
                showingSettings = true
            }
            .buttonStyle(.borderedProminent)
        }
    }
}
