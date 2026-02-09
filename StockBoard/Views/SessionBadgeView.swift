import SwiftUI

struct SessionBadgeView: View {
    let session: MarketSession

    var body: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(session.color)
                .frame(width: 8, height: 8)

            Text(session.shortLabel)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundStyle(session.color)

            Spacer()

            Text(MarketSessionDetector.currentETTimeString())
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}
