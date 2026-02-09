import SwiftUI

struct AddTickerView: View {
    @EnvironmentObject private var store: PortfolioStore
    @StateObject private var viewModel = AddTickerViewModel()
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                if viewModel.isSearching {
                    HStack {
                        Spacer()
                        ProgressView("Searching...")
                        Spacer()
                    }
                } else if viewModel.results.isEmpty && !viewModel.searchText.isEmpty {
                    Text("No results found")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(viewModel.results) { symbol in
                        let alreadyAdded = store.tickers.contains { $0.symbol == symbol.symbol }
                        Button {
                            guard !alreadyAdded else { return }
                            store.addTicker(PortfolioTicker(
                                symbol: symbol.symbol,
                                name: symbol.description
                            ))
                            dismiss()
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(symbol.symbol)
                                        .font(.headline)
                                    Text(symbol.description)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                        .lineLimit(1)
                                }

                                Spacer()

                                if alreadyAdded {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(.green)
                                }
                            }
                        }
                        .disabled(alreadyAdded)
                    }
                }

                if !store.canAddMore {
                    Section {
                        Text("Maximum of \(Constants.maxTickers) stocks reached.")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .searchable(text: $viewModel.searchText, prompt: "Search symbols (e.g. AAPL)")
            .navigationTitle("Add Stock")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}
