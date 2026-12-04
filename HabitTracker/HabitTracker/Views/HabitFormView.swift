import SwiftUI
import SwiftData

/// Add a new habit (`habit == nil`) or edit an existing one.
struct HabitFormView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    let habit: Habit?
    let nextSortOrder: Int

    @State private var name: String
    @State private var emoji: String
    @State private var colorHex: String
    @State private var schedule: Set<Int>
    @State private var reminderOn: Bool
    @State private var reminderTime: Date

    init(habit: Habit?, nextSortOrder: Int) {
        self.habit = habit
        self.nextSortOrder = nextSortOrder
        _name = State(initialValue: habit?.name ?? "")
        _emoji = State(initialValue: habit?.emoji ?? "✅")
        _colorHex = State(initialValue: habit?.colorHex ?? HabitPalette.colors[3])
        _schedule = State(initialValue: habit?.schedule ?? Set(1...7))
        _reminderOn = State(initialValue: habit?.reminderTime != nil)
        _reminderTime = State(initialValue: habit?.reminderTime
            ?? Calendar.current.date(bySettingHour: 9, minute: 0, second: 0, of: Date())!)
    }

    private var trimmedName: String { name.trimmingCharacters(in: .whitespacesAndNewlines) }
    private var canSave: Bool { !trimmedName.isEmpty && !schedule.isEmpty }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    HStack(spacing: 12) {
                        Text(emoji)
                            .font(.title)
                            .frame(width: 48, height: 48)
                            .background(Color(hex: colorHex).opacity(0.18), in: Circle())
                        TextField("Habit name, e.g. Drink water", text: $name)
                            .font(.title3)
                            .submitLabel(.done)
                    }
                }

                Section("Icon") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 8), spacing: 10) {
                        ForEach(HabitPalette.emojis, id: \.self) { option in
                            Text(option)
                                .font(.title2)
                                .frame(width: 36, height: 36)
                                .background(
                                    Circle().fill(option == emoji ? Color(hex: colorHex).opacity(0.3) : .clear)
                                )
                                .onTapGesture { emoji = option }
                                .accessibilityAddTraits(option == emoji ? .isSelected : [])
                        }
                    }
                    .padding(.vertical, 4)
                    TextField("Or type any emoji", text: Binding(
                        get: { HabitPalette.emojis.contains(emoji) ? "" : emoji },
                        set: { newValue in
                            if let last = newValue.last { emoji = String(last) }
                        }
                    ))
                }

                Section("Colour") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 6), spacing: 12) {
                        ForEach(HabitPalette.colors, id: \.self) { hex in
                            Circle()
                                .fill(Color(hex: hex))
                                .frame(width: 32, height: 32)
                                .overlay {
                                    if hex == colorHex {
                                        Image(systemName: "checkmark")
                                            .font(.caption.bold())
                                            .foregroundStyle(.white)
                                    }
                                }
                                .onTapGesture { colorHex = hex }
                                .accessibilityAddTraits(hex == colorHex ? .isSelected : [])
                        }
                    }
                    .padding(.vertical, 4)
                }

                Section {
                    HStack(spacing: 6) {
                        ForEach(Weekdays.ordered, id: \.self) { weekday in
                            let selected = schedule.contains(weekday)
                            Button {
                                if selected { schedule.remove(weekday) } else { schedule.insert(weekday) }
                            } label: {
                                Text(Calendar.current.veryShortWeekdaySymbols[weekday - 1])
                                    .font(.subheadline.bold())
                                    .frame(maxWidth: .infinity, minHeight: 36)
                                    .foregroundStyle(selected ? Color.white : Color.primary)
                                    .background(
                                        Circle().fill(selected ? Color(hex: colorHex) : Color.secondary.opacity(0.15))
                                    )
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(Calendar.current.weekdaySymbols[weekday - 1])
                            .accessibilityAddTraits(selected ? .isSelected : [])
                        }
                    }
                    .padding(.vertical, 4)

                    HStack {
                        presetButton("Every day", Set(1...7))
                        presetButton("Weekdays", [2, 3, 4, 5, 6])
                        presetButton("Weekends", [1, 7])
                    }
                } header: {
                    Text("Repeat on")
                } footer: {
                    if schedule.isEmpty { Text("Pick at least one day.").foregroundStyle(.red) }
                }

                Section("Reminder") {
                    Toggle("Daily reminder", isOn: $reminderOn.animation())
                    if reminderOn {
                        DatePicker("Time", selection: $reminderTime, displayedComponents: .hourAndMinute)
                    }
                }
            }
            .navigationTitle(habit == nil ? "New habit" : "Edit habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                        .disabled(!canSave)
                }
            }
        }
    }

    private func presetButton(_ title: String, _ days: Set<Int>) -> some View {
        Button(title) { schedule = days }
            .buttonStyle(.bordered)
            .controlSize(.small)
            .tint(schedule == days ? Color(hex: colorHex) : .secondary)
            .frame(maxWidth: .infinity)
    }

    private func save() {
        let weekdays = schedule.sorted()
        let reminder = reminderOn ? reminderTime : nil

        let target: Habit
        if let habit {
            habit.name = trimmedName
            habit.emoji = emoji
            habit.colorHex = colorHex
            habit.scheduledWeekdays = weekdays
            habit.reminderTime = reminder
            target = habit
        } else {
            target = Habit(name: trimmedName,
                           emoji: emoji,
                           colorHex: colorHex,
                           scheduledWeekdays: weekdays,
                           reminderTime: reminder,
                           sortOrder: nextSortOrder)
            context.insert(target)
        }
        try? context.save()

        Task { await NotificationManager.update(for: target) }
        dismiss()
    }
}
