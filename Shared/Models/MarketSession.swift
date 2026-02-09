import SwiftUI

enum MarketSession: String, Codable {
    case preMarket
    case regular
    case afterHours
    case closed

    var shortLabel: String {
        switch self {
        case .preMarket: return "PRE"
        case .regular: return "LIVE"
        case .afterHours: return "POST"
        case .closed: return "CLOSED"
        }
    }

    var color: Color {
        switch self {
        case .preMarket: return .orange
        case .regular: return .green
        case .afterHours: return .blue
        case .closed: return .gray
        }
    }

    var refreshInterval: TimeInterval {
        switch self {
        case .preMarket, .afterHours:
            return Constants.extendedRefreshInterval
        case .regular:
            return Constants.regularRefreshInterval
        case .closed:
            return Constants.closedRefreshInterval
        }
    }

    var widgetRefreshMinutes: Int {
        switch self {
        case .regular:
            return Constants.widgetRegularMinutes
        case .preMarket, .afterHours:
            return Constants.widgetExtendedMinutes
        case .closed:
            return Constants.widgetClosedMinutes
        }
    }
}
