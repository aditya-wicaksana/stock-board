import SwiftUI

struct LargeWidgetView: View {
    let entry: StockWidgetEntry

    private var displayQuotes: [StockQuote] {
        Array(entry.quotes.prefix(6))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 4) {
                Circle()
                    .fill(entry.session.color)
                    .frame(width: 6, height: 6)
                Text(entry.session.shortLabel)
                    .font(.caption2)
                    .fontWeight(.semibold)
                    .foregroundStyle(entry.session.color)
                Spacer()
                Text("StockBoard")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            .padding(.bottom, 8)

            if displayQuotes.isEmpty {
                Spacer()
                HStack {
                    Spacer()
                    Text("Add stocks in the StockBoard app")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                }
                Spacer()
            } else {
                ForEach(Array(displayQuotes.enumerated()), id: \.element.id) { index, quote in
                    WidgetTickerRowView(quote: quote, compact: false)
                        .padding(.vertical, 6)
                    if index < displayQuotes.count - 1 {
                        Divider()
                    }
                }
                Spacer(minLength: 0)
            }

            HStack {
                Spacer()
                Text("Updated \(entry.date.formatted(date: .omitted, time: .shortened))")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            }
        }
    }
}
