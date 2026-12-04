import XCTest
@testable import HabitTracker

@MainActor
final class StreakCalculatorTests: XCTestCase {

    // 2026-12-07 is a Monday. Weekday numbers: 1 = Sun ... 7 = Sat.
    private let monday = Day(year: 2026, month: 12, day: 7)
    private let everyDay: Set<Int> = Set(1...7)
    private let weekdays: Set<Int> = [2, 3, 4, 5, 6]

    private func days(_ offsets: [Int], from base: Day) -> Set<Day> {
        Set(offsets.map { base.adding(days: $0) })
    }

    // MARK: Day

    func testDayKeyRoundTrip() {
        let day = Day(year: 2026, month: 3, day: 9)
        XCTAssertEqual(day.key, "2026-03-09")
        XCTAssertEqual(Day(key: "2026-03-09"), day)
        XCTAssertNil(Day(key: "nonsense"))
    }

    func testDayArithmeticCrossesMonthAndYear() {
        XCTAssertEqual(Day(year: 2026, month: 12, day: 31).adding(days: 1), Day(year: 2027, month: 1, day: 1))
        XCTAssertEqual(Day(year: 2028, month: 3, day: 1).adding(days: -1), Day(year: 2028, month: 2, day: 29))
        XCTAssertEqual(Day(year: 2026, month: 1, day: 31).adding(months: 1).firstOfMonth, Day(year: 2026, month: 2, day: 1))
    }

    func testWeekday() {
        XCTAssertEqual(monday.weekday, 2)
        XCTAssertEqual(monday.adding(days: -1).weekday, 1) // Sunday
    }

    func testDayFromDateUsesGivenTimeZone() {
        // 2026-12-07 23:30 in New York is already 2026-12-08 in UTC.
        let date = ISO8601DateFormatter().date(from: "2026-12-08T04:30:00Z")!
        XCTAssertEqual(Day(date, timeZone: TimeZone(identifier: "America/New_York")!), monday)
        XCTAssertEqual(Day(date, timeZone: TimeZone(identifier: "UTC")!), monday.adding(days: 1))
    }

    // MARK: Current streak

    func testNoCompletionsMeansZero() {
        XCTAssertEqual(StreakCalculator.currentStreak(completed: [], schedule: everyDay, today: monday), 0)
    }

    func testConsecutiveDaysIncludingToday() {
        let done = days([-2, -1, 0], from: monday)
        XCTAssertEqual(StreakCalculator.currentStreak(completed: done, schedule: everyDay, today: monday), 3)
    }

    func testTodayNotDoneYetDoesNotBreakStreak() {
        let done = days([-3, -2, -1], from: monday)
        XCTAssertEqual(StreakCalculator.currentStreak(completed: done, schedule: everyDay, today: monday), 3)
    }

    func testMissedYesterdayBreaksStreak() {
        let done = days([-3, -2], from: monday)
        XCTAssertEqual(StreakCalculator.currentStreak(completed: done, schedule: everyDay, today: monday), 0)
    }

    func testUnscheduledWeekendDoesNotBreakStreak() {
        // Done Wed, Thu, Fri; weekend not scheduled; today (Monday) done.
        let done = days([-5, -4, -3, 0], from: monday)
        XCTAssertEqual(StreakCalculator.currentStreak(completed: done, schedule: weekdays, today: monday), 4)
    }

    func testBonusCompletionOnUnscheduledDayCounts() {
        // Fri, Sat (bonus), Mon.
        let done = days([-3, -2, 0], from: monday)
        XCTAssertEqual(StreakCalculator.currentStreak(completed: done, schedule: weekdays, today: monday), 3)
    }

    // MARK: Longest streak

    func testLongestStreakFindsBestRun() {
        // Run of 4, a gap, then a run of 2 ending today.
        let done = days([-10, -9, -8, -7, -1, 0], from: monday)
        XCTAssertEqual(StreakCalculator.longestStreak(completed: done, schedule: everyDay, today: monday), 4)
        XCTAssertEqual(StreakCalculator.currentStreak(completed: done, schedule: everyDay, today: monday), 2)
    }

    func testLongestStreakSkipsUnscheduledDays() {
        // Mon to Fri of the previous week, then this Monday: 6 in a row with the weekend skipped.
        let done = days([-7, -6, -5, -4, -3, 0], from: monday)
        XCTAssertEqual(StreakCalculator.longestStreak(completed: done, schedule: weekdays, today: monday), 6)
    }

    // MARK: Completion rate

    func testCompletionRate() {
        // Thursday to today (Monday). Thu and Sat done, Fri and Sun missed, today not done yet (so not counted).
        let start = monday.adding(days: -4)
        let done = days([-4, -2], from: monday)
        let rate = StreakCalculator.completionRate(completed: done, schedule: everyDay, start: start, today: monday)
        XCTAssertEqual(rate, 2.0 / 4.0, accuracy: 0.0001)
    }
}
