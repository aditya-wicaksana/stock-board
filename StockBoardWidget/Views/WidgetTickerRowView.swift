import SwiftUI

struct WidgetTickerRowView: View {
    let quote: StockQuote
    let compact: Bool

    init(quote: StockQuote, compact: Bool = false) {
        self.quote = quote
        self.compact = compact
    }

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 1) {
                Text(quote.symbol)
                    .font(compact ? .caption : .subheadline)
                    .fontWeight(.bold)
                if !compact {
                    Text(quote.formattedPrice)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()

            if compact {
                Text(quote.formattedPrice)
                    .font(.caption)
                    .monospacedDigit()
            }

            Text(quote.formattedChangePercent)
                .font(compact ? .caption2 : .caption)
                .fontWeight(.medium)
                .padding(.horizontal, 6)
                .padding(.vertical, 2)
                .background(quote.changeColor.opacity(0.15))
                .foregroundStyle(quote.changeColor)
                .clipShape(Capsule())
        }
    }
}
