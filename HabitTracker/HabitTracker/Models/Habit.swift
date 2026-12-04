import Foundation
import SwiftData

@Model
final class Habit {
    var id: UUID = UUID()
    var name: String = ""
    var emoji: String = "✅"
    var colorHex: String = "#34C759"
    /// Weekdays the habit is due: 1 = Sunday ... 7 = Saturday.
    var scheduledWeekdays: [Int] = [1, 2, 3, 4, 5, 6, 7]
    /// Only the hour and minute are used. nil = no reminder.
    var reminderTime: Date?
    var createdAt: Date = Date()
    var sortOrder: Int = 0

    @Relationship(deleteRule: .cascade, inverse: \Completion.habit)
    var completions: [Completion]? = []

    init(name: String,
         emoji: String,
         colorHex: String,
         scheduledWeekdays: [Int],
         reminderTime: Date?,
         sortOrder: Int) {
        self.name = name
        self.emoji = emoji
        self.colorHex = colorHex
        self.scheduledWeekdays = scheduledWeekdays
        self.reminderTime = reminderTime
        self.sortOrder = sortOrder
        self.createdAt = Date()
    }
}

extension Habit {
    var schedule: Set<Int> { Set(scheduledWeekdays) }

    var completedDays: Set<Day> {
        Set((completions ?? []).compactMap { Day(key: $0.dayKey) })
    }

    var startDay: Day { Day(createdAt) }

    func isDue(on day: Day) -> Bool { schedule.contains(day.weekday) }

    func isCompleted(on day: Day) -> Bool {
        (completions ?? []).contains { $0.dayKey == day.key }
    }

    func currentStreak(today: Day = .today) -> Int {
        StreakCalculator.currentStreak(completed: completedDays, schedule: schedule, today: today)
    }

    func longestStreak(today: Day = .today) -> Int {
        StreakCalculator.longestStreak(completed: completedDays, schedule: schedule, today: today)
    }

    func completionRate(today: Day = .today) -> Double {
        let start = min(startDay, completedDays.min() ?? startDay)
        return StreakCalculator.completionRate(completed: completedDays, schedule: schedule, start: start, today: today)
    }

    /// Ticks the habit for `day`, or unticks it if it was already done.
    func toggleCompletion(on day: Day, in context: ModelContext) {
        if let existing = (completions ?? []).first(where: { $0.dayKey == day.key }) {
            context.delete(existing)
        } else {
            let completion = Completion(day: day)
            context.insert(completion)
            completion.habit = self
        }
        try? context.save()
    }

    /// Readable summary of the schedule, e.g. "Every day", "Weekdays", "Mon, Wed, Fri".
    var scheduleDescription: String {
        let s = schedule
        if s.count == 7 { return "Every day" }
        if s == [2, 3, 4, 5, 6] { return "Weekdays" }
        if s == [1, 7] { return "Weekends" }
        let symbols = Calendar.current.shortWeekdaySymbols
        return Weekdays.ordered.filter { s.contains($0) }.map { symbols[$0 - 1] }.joined(separator: ", ")
    }
}

enum Weekdays {
    /// Weekday numbers in the order the user's locale shows them (e.g. Mon first in the UK).
    static var ordered: [Int] {
        let first = Calendar.current.firstWeekday
        return (0..<7).map { (first - 1 + $0) % 7 + 1 }
    }
}
