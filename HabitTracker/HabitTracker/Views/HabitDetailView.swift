import SwiftUI
import SwiftData

struct HabitDetailView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @Bindable var habit: Habit

    @State private var showingEdit = false
    @State private var confirmingDelete = false

    private var today: Day { .today }
    private var color: Color { Color(hex: habit.colorHex) }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                header

                HStack(spacing: 12) {
                    StatCard(title: "Current", value: "\(habit.currentStreak(today: today))", unit: "days", color: color)
                    StatCard(title: "Best", value: "\(habit.longestStreak(today: today))", unit: "days", color: color)
                    StatCard(title: "Total", value: "\(habit.completedDays.count)", unit: "times", color: color)
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("History").font(.headline)
                    HistoryCalendarView(habit: habit)
                    Text("Tap a past day to fix a missed tick.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding()
                .background(.background.secondary, in: RoundedRectangle(cornerRadius: 16))

                Button(role: .destructive) {
                    confirmingDelete = true
                } label: {
                    Label("Delete habit", systemImage: "trash")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .padding(.top, 8)
            }
            .padding()
        }
        .navigationTitle(habit.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            Button("Edit") { showingEdit = true }
        }
        .sheet(isPresented: $showingEdit) {
            HabitFormView(habit: habit, nextSortOrder: habit.sortOrder)
        }
        .confirmationDialog("Delete \(habit.name)?", isPresented: $confirmingDelete, titleVisibility: .visible) {
            Button("Delete habit and its history", role: .destructive) {
                let toDelete = habit
                NotificationManager.removeReminders(for: toDelete.id)
                // Leave the screen first so it doesn't redraw a habit that no longer exists.
                dismiss()
                Task {
                    try? await Task.sleep(for: .milliseconds(450))
                    context.delete(toDelete)
                    try? context.save()
                }
            }
        } message: {
            Text("This can't be undone.")
        }
    }

    private var header: some View {
        VStack(spacing: 8) {
            Text(habit.emoji)
                .font(.system(size: 48))
                .frame(width: 88, height: 88)
                .background(color.opacity(0.18), in: Circle())
            Text(habit.name).font(.title2.bold())
            HStack(spacing: 6) {
                Text(habit.scheduleDescription)
                if let time = habit.reminderTime {
                    Text("·")
                    Image(systemName: "bell.fill")
                    Text(time, format: .dateTime.hour().minute())
                }
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)
            Text("\(Int((habit.completionRate(today: today) * 100).rounded()))% of scheduled days completed")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

private struct StatCard: View {
    let title: String
    let value: String
    let unit: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            Text(title).font(.caption).foregroundStyle(.secondary)
            Text(value).font(.title.bold()).foregroundStyle(color).monospacedDigit()
            Text(unit).font(.caption2).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(.background.secondary, in: RoundedRectangle(cornerRadius: 14))
    }
}
