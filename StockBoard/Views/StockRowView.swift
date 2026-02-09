import SwiftUI

struct StockRowView: View {
    let ticker: PortfolioTicker
    let quote: StockQuote?

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(ticker.symbol)
                    .font(.headline)
                    .fontWeight(.bold)
                Text(ticker.name)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Spacer()

            if let quote {
                VStack(alignment: .trailing, spacing: 2) {
                    Text(quote.formattedPrice)
                        .font(.headline)
                        .monospacedDigit()

                    HStack(spacing: 4) {
                        Text(quote.formattedChange)
                        Text(quote.formattedChangePercent)
                    }
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(quote.changeColor)
                }
            } else {
                ProgressView()
            }
        }
        .padding(.vertical, 4)
    }
}
