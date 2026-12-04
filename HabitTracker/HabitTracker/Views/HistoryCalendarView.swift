import SwiftUI
import SwiftData

/// A month grid showing which days a habit was done. Past days can be tapped to toggle.
struct HistoryCalendarView: View {
    @Environment(\.modelContext) private var context
    let habit: Habit

    @State private var month: Day = Day.today.firstOfMonth

    private let today = Day.today
    private var color: Color { Color(hex: habit.colorHex) }
    private var columns: [GridItem] { Array(repeating: GridItem(.flexible(), spacing: 4), count: 7) }

    /// Blank cells (nil) before the 1st so it lines up under the right weekday.
    private var cells: [Day?] {
        let first = month.firstOfMonth
        let leading = (first.weekday - Calendar.current.firstWeekday + 7) % 7
        let days = (0..<first.daysInMonth).map { first.adding(days: $0) }
        return Array(repeating: nil, count: leading) + days
    }

    var body: some View {
        let completed = habit.completedDays
        let start = min(habit.startDay, completed.min() ?? habit.startDay)

        VStack(spacing: 10) {
            HStack {
                Button {
                    month = month.adding(months: -1)
                } label: {
                    Image(systemName: "chevron.left")
                }
                .accessibilityLabel("Previous month")
                Spacer()
                Text(month.displayDate, format: .dateTime.month(.wide).year())
                    .font(.subheadline.bold())
                Spacer()
                Button {
                    month = month.adding(months: 1)
                } label: {
                    Image(systemName: "chevron.right")
                }
                .disabled(month >= today.firstOfMonth)
                .accessibilityLabel("Next month")
            }
            .buttonStyle(.borderless)

            LazyVGrid(columns: columns, spacing: 6) {
                ForEach(Weekdays.ordered, id: \.self) { weekday in
                    Text(Calendar.current.veryShortWeekdaySymbols[weekday - 1])
                        .font(.caption2.bold())
                        .foregroundStyle(.secondary)
                }
                ForEach(Array(cells.enumerated()), id: \.offset) { _, day in
                    if let day {
                        DayCell(
                            day: day,
                            isDone: completed.contains(day),
                            isDue: habit.isDue(on: day),
                            isMissed: !completed.contains(day) && habit.isDue(on: day) && day >= start && day < today,
                            isToday: day == today,
                            isFuture: day > today,
                            color: color
                        )
                        .onTapGesture {
                            guard day <= today else { return }
                            withAnimation(.snappy) {
                                habit.toggleCompletion(on: day, in: context)
                            }
                        }
                    } else {
                        Color.clear.frame(height: 34)
                    }
                }
            }
        }
    }
}

private struct DayCell: View {
    let day: Day
    let isDone: Bool
    let isDue: Bool
    let isMissed: Bool
    let isToday: Bool
    let isFuture: Bool
    let color: Color

    var body: some View {
        Text("\(day.day)")
            .font(.footnote.weight(isToday ? .bold : .regular))
            .monospacedDigit()
            .frame(width: 34, height: 34)
            .foregroundStyle(isDone ? Color.white : (isDue && !isFuture ? Color.primary : Color.secondary.opacity(0.6)))
            .background {
                if isDone {
                    Circle().fill(color)
                } else if isMissed {
                    Circle().strokeBorder(color.opacity(0.35), lineWidth: 1.5)
                }
            }
            .overlay {
                if isToday && !isDone {
                    Circle().strokeBorder(color, lineWidth: 2)
                }
            }
            .contentShape(Circle())
            .accessibilityLabel(Text(day.displayDate, format: .dateTime.day().month().year()))
            .accessibilityValue(isDone ? "Done" : (isMissed ? "Missed" : ""))
    }
}
