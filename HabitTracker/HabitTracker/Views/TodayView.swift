import SwiftUI
import SwiftData

struct TodayView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.scenePhase) private var scenePhase
    @Query(sort: [SortDescriptor(\Habit.sortOrder), SortDescriptor(\Habit.createdAt)])
    private var habits: [Habit]

    @State private var today = Day.today
    @State private var showingAddHabit = false

    private var dueToday: [Habit] { habits.filter { $0.isDue(on: today) } }
    private var notDueToday: [Habit] { habits.filter { !$0.isDue(on: today) } }
    private var doneCount: Int { dueToday.filter { $0.isCompleted(on: today) }.count }

    var body: some View {
        NavigationStack {
            List {
                if !dueToday.isEmpty {
                    Section {
                        TodayProgressHeader(done: doneCount, total: dueToday.count, day: today)
                    }
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets())
                }

                if !dueToday.isEmpty {
                    Section("Due today") {
                        ForEach(dueToday) { habit in
                            NavigationLink(value: habit) {
                                HabitRowView(habit: habit, day: today)
                            }
                        }
                        .onDelete { delete(at: $0, from: dueToday) }
                    }
                }

                if !notDueToday.isEmpty {
                    Section("Not scheduled today") {
                        ForEach(notDueToday) { habit in
                            NavigationLink(value: habit) {
                                HabitRowView(habit: habit, day: today)
                            }
                        }
                        .onDelete { delete(at: $0, from: notDueToday) }
                    }
                }
            }
            .overlay {
                if habits.isEmpty {
                    ContentUnavailableView {
                        Label("No habits yet", systemImage: "checklist")
                    } description: {
                        Text("Add a habit you want to build, then tick it off each day.")
                    } actions: {
                        Button("Add your first habit") { showingAddHabit = true }
                            .buttonStyle(.borderedProminent)
                    }
                }
            }
            .navigationTitle("Today")
            .navigationDestination(for: Habit.self) { habit in
                HabitDetailView(habit: habit)
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingAddHabit = true
                    } label: {
                        Label("Add habit", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddHabit) {
                HabitFormView(habit: nil, nextSortOrder: (habits.map(\.sortOrder).max() ?? -1) + 1)
            }
            .onChange(of: scenePhase) { _, phase in
                // Roll over to the new day if the app was left open overnight.
                if phase == .active { today = .today }
            }
        }
    }

    private func delete(at offsets: IndexSet, from list: [Habit]) {
        for index in offsets {
            let habit = list[index]
            NotificationManager.removeReminders(for: habit.id)
            context.delete(habit)
        }
        try? context.save()
    }
}

private struct TodayProgressHeader: View {
    let done: Int
    let total: Int
    let day: Day

    private var fraction: Double { total == 0 ? 0 : Double(done) / Double(total) }

    var body: some View {
        HStack(spacing: 20) {
            ProgressRing(progress: fraction, color: .green, lineWidth: 10)
                .frame(width: 64, height: 64)
                .overlay {
                    Text("\(Int((fraction * 100).rounded()))%")
                        .font(.subheadline.bold())
                        .monospacedDigit()
                }
            VStack(alignment: .leading, spacing: 4) {
                Text(day.displayDate, format: .dateTime.weekday(.wide).day().month(.wide))
                    .font(.headline)
                Text(done == total ? "All done today 🎉" : "\(done) of \(total) done")
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding(.vertical, 8)
    }
}
