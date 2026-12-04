import Foundation

/// A calendar day (year, month, day) with no time and no time zone.
///
/// Completions are stored as days rather than timestamps, so a habit you tick
/// at 11pm stays on that day even if you later travel to another time zone.
struct Day: Hashable, Comparable, Codable, CustomStringConvertible {
    let year: Int
    let month: Int
    let day: Int

    init(year: Int, month: Int, day: Int) {
        self.year = year
        self.month = month
        self.day = day
    }

    /// The day `date` falls on in the given time zone (the device's by default).
    init(_ date: Date, timeZone: TimeZone = .current) {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        let c = calendar.dateComponents([.year, .month, .day], from: date)
        self.init(year: c.year!, month: c.month!, day: c.day!)
    }

    /// Parses a key in the form "yyyy-MM-dd".
    init?(key: String) {
        let parts = key.split(separator: "-").compactMap { Int($0) }
        guard parts.count == 3 else { return nil }
        self.init(year: parts[0], month: parts[1], day: parts[2])
    }

    static var today: Day { Day(Date()) }

    /// Storage key, e.g. "2026-12-04". Sorts correctly as a string.
    var key: String { String(format: "%04d-%02d-%02d", year, month, day) }

    var description: String { key }

    // MARK: Arithmetic (done in UTC so it never depends on the device time zone)

    private static let utc: Calendar = {
        var c = Calendar(identifier: .gregorian)
        c.timeZone = TimeZone(identifier: "UTC")!
        return c
    }()

    /// Midnight UTC on this day. Only used internally for arithmetic.
    private var utcDate: Date {
        Day.utc.date(from: DateComponents(year: year, month: month, day: day))!
    }

    func adding(days n: Int) -> Day {
        Day(Day.utc.date(byAdding: .day, value: n, to: utcDate)!, timeZone: Day.utc.timeZone)
    }

    func adding(months n: Int) -> Day {
        Day(Day.utc.date(byAdding: .month, value: n, to: utcDate)!, timeZone: Day.utc.timeZone)
    }

    /// 1 = Sunday ... 7 = Saturday (same numbering as `Calendar.component(.weekday)`).
    var weekday: Int { Day.utc.component(.weekday, from: utcDate) }

    var firstOfMonth: Day { Day(year: year, month: month, day: 1) }

    var daysInMonth: Int { Day.utc.range(of: .day, in: .month, for: utcDate)!.count }

    /// Number of days from `self` to `other` (positive if `other` is later).
    func days(to other: Day) -> Int {
        Day.utc.dateComponents([.day], from: utcDate, to: other.utcDate).day!
    }

    /// A `Date` at noon local time on this day. Use it for display formatting.
    var displayDate: Date {
        Calendar.current.date(from: DateComponents(year: year, month: month, day: day, hour: 12))!
    }

    static func < (lhs: Day, rhs: Day) -> Bool {
        (lhs.year, lhs.month, lhs.day) < (rhs.year, rhs.month, rhs.day)
    }
}
