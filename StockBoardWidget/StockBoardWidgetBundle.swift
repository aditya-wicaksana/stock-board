import WidgetKit
import SwiftUI

@main
struct StockBoardWidgetBundle: WidgetBundle {
    var body: some Widget {
        StockBoardWidget()
    }
}

struct StockBoardWidget: Widget {
    let kind: String = "StockBoardWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: StockTimelineProvider()) { entry in
            StockWidgetEntryView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Stock Prices")
        .description("View your tracked stock prices at a glance.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
    }
}
