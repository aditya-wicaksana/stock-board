import SwiftUI

struct MediumWidgetView: View {
    let entry: StockWidgetEntry

    private var displayQuotes: [StockQuote] {
        Array(entry.quotes.prefix(4))
    }

    var body: some View {
        VStack(spacing: 6) {
            HStack(spacing: 4) {
                Circle()
                    .fill(entry.session.color)
                    .frame(width: 6, height: 6)
                Text(entry.session.shortLabel)
                    .font(.caption2)
                    .fontWeight(.semibold)
                    .foregroundStyle(entry.session.color)
                Spacer()
            }

            if displayQuotes.isEmpty {
                Spacer()
                Text("Add stocks in the StockBoard app")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Spacer()
            } else {
                let rows = stride(from: 0, to: displayQuotes.count, by: 2).map { i in
                    Array(displayQuotes[i..<min(i + 2, displayQuotes.count)])
                }

                ForEach(Array(rows.enumerated()), id: \.offset) { _, row in
                    HStack(spacing: 12) {
                        ForEach(row) { quote in
                            WidgetTickerRowView(quote: quote, compact: false)
                                .frame(maxWidth: .infinity)
                        }
                        if row.count == 1 {
                            Spacer()
                                .frame(maxWidth: .infinity)
                        }
                    }
                }
                Spacer(minLength: 0)
            }
        }
    }
}
