import Foundation

/// Pure streak logic, kept free of SwiftData so it is easy to unit test.
///
/// Rules:
/// - A streak counts the days a habit was completed in a row.
/// - Days the habit isn't scheduled are skipped: they neither add to nor break a streak,
///   unless you completed it anyway, in which case that day counts.
/// - Today never breaks the current streak: if today is due and not done yet,
///   the streak shown is the one up to yesterday.
enum StreakCalculator {

    static func currentStreak(completed: Set<Day>, schedule: Set<Int>, today: Day) -> Int {
        guard let earliest = completed.min() else { return 0 }
        var streak = 0
        var day = today
        while day >= earliest {
            if completed.contains(day) {
                streak += 1
            } else if schedule.contains(day.weekday) && day != today {
                break
            }
            day = day.adding(days: -1)
        }
        return streak
    }

    static func longestStreak(completed: Set<Day>, schedule: Set<Int>, today: Day) -> Int {
        guard let earliest = completed.min() else { return 0 }
        var longest = 0
        var running = 0
        var day = earliest
        let last = max(today, completed.max()!)
        while day <= last {
            if completed.contains(day) {
                running += 1
                longest = max(longest, running)
            } else if schedule.contains(day.weekday) && day != today {
                running = 0
            }
            day = day.adding(days: 1)
        }
        return longest
    }

    /// Share of scheduled days completed between `start` and `today` (0...1).
    /// Today is left out if it hasn't been completed yet.
    static func completionRate(completed: Set<Day>, schedule: Set<Int>, start: Day, today: Day) -> Double {
        guard start <= today else { return 0 }
        var due = 0
        var done = 0
        var day = start
        while day <= today {
            if schedule.contains(day.weekday) {
                if completed.contains(day) {
                    due += 1
                    done += 1
                } else if day != today {
                    due += 1
                }
            }
            day = day.adding(days: 1)
        }
        return due == 0 ? 0 : Double(done) / Double(due)
    }
}
