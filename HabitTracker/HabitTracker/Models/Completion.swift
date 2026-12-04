import Foundation
import SwiftData

/// One day on which a habit was done.
@Model
final class Completion {
    var id: UUID = UUID()
    /// The day in "yyyy-MM-dd" form (see `Day.key`).
    var dayKey: String = ""
    var createdAt: Date = Date()
    var habit: Habit?

    init(day: Day) {
        self.dayKey = day.key
        self.createdAt = Date()
    }
}
