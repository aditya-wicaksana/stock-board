import SwiftUI

struct SmallWidgetView: View {
    let entry: StockWidgetEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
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

            if entry.quotes.isEmpty {
                Spacer()
                Text("Add stocks in app")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Spacer()
            } else {
                ForEach(entry.quotes.prefix(2)) { quote in
                    WidgetTickerRowView(quote: quote, compact: true)
                }
                Spacer(minLength: 0)
            }
        }
    }
}
