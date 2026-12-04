import SwiftUI
import SwiftData

struct HabitRowView: View {
    @Environment(\.modelContext) private var context
    let habit: Habit
    let day: Day

    private var isDone: Bool { habit.isCompleted(on: day) }
    private var color: Color { Color(hex: habit.colorHex) }

    var body: some View {
        HStack(spacing: 14) {
            Text(habit.emoji)
                .font(.title2)
                .frame(width: 44, height: 44)
                .background(color.opacity(0.18), in: Circle())

            VStack(alignment: .leading, spacing: 2) {
                Text(habit.name)
                    .font(.body.weight(.medium))
                    .strikethrough(isDone, color: .secondary)
                    .foregroundStyle(isDone ? Color.secondary : Color.primary)
                let streak = habit.currentStreak(today: day)
                Text(streak > 0 ? "🔥 \(streak) day streak" : habit.scheduleDescription)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Button {
                withAnimation(.snappy) {
                    habit.toggleCompletion(on: day, in: context)
                }
            } label: {
                Image(systemName: isDone ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 30))
                    .foregroundStyle(isDone ? color : Color.secondary.opacity(0.5))
                    .contentTransition(.symbolEffect(.replace))
            }
            // Borderless keeps the tap on the button instead of opening the row's NavigationLink.
            .buttonStyle(.borderless)
            .sensoryFeedback(.success, trigger: isDone) { _, new in new }
            .accessibilityLabel(isDone ? "Mark \(habit.name) as not done" : "Mark \(habit.name) as done")
        }
        .padding(.vertical, 4)
    }
}

struct ProgressRing: View {
    let progress: Double
    let color: Color
    var lineWidth: CGFloat = 8

    var body: some View {
        ZStack {
            Circle().stroke(color.opacity(0.2), lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: max(0, min(1, progress)))
                .stroke(color, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.snappy, value: progress)
        }
    }
}
