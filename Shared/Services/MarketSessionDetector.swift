import Foundation

enum MarketSessionDetector {
    private static let easternTimeZone = TimeZone(identifier: "America/New_York")!

    static func currentSession(at date: Date = .now) -> MarketSession {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = easternTimeZone

        let weekday = calendar.component(.weekday, from: date)
        // 1 = Sunday, 7 = Saturday
        guard (2...6).contains(weekday) else {
            return .closed
        }

        let hour = calendar.component(.hour, from: date)
        let minute = calendar.component(.minute, from: date)
        let totalMinutes = hour * 60 + minute

        let preMarketOpen = 4 * 60       // 4:00 AM
        let regularOpen = 9 * 60 + 30    // 9:30 AM
        let regularClose = 16 * 60       // 4:00 PM
        let afterHoursClose = 20 * 60    // 8:00 PM

        if totalMinutes >= preMarketOpen && totalMinutes < regularOpen {
            return .preMarket
        } else if totalMinutes >= regularOpen && totalMinutes < regularClose {
            return .regular
        } else if totalMinutes >= regularClose && totalMinutes < afterHoursClose {
            return .afterHours
        } else {
            return .closed
        }
    }

    static func currentETTimeString(at date: Date = .now) -> String {
        let formatter = DateFormatter()
        formatter.timeZone = easternTimeZone
        formatter.dateFormat = "h:mm a"
        return formatter.string(from: date) + " ET"
    }
}
