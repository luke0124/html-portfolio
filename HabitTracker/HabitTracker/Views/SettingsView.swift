import SwiftUI
import UIKit
import SwiftData
import UniformTypeIdentifiers
import UserNotifications

struct SettingsView: View {
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.openURL) private var openURL
    @Query(sort: [SortDescriptor(\Habit.sortOrder), SortDescriptor(\Habit.createdAt)])
    private var habits: [Habit]

    @State private var status: UNAuthorizationStatus = .notDetermined

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    HStack {
                        Label("Notifications", systemImage: "bell")
                        Spacer()
                        Text(statusText).foregroundStyle(.secondary)
                    }
                    switch status {
                    case .notDetermined:
                        Button("Allow reminders") {
                            Task {
                                await NotificationManager.requestPermission()
                                await NotificationManager.rescheduleAll(habits)
                                await refresh()
                            }
                        }
                    case .denied:
                        Button("Open iPhone Settings") {
                            if let url = URL(string: UIApplication.openSettingsURLString) { openURL(url) }
                        }
                    default:
                        Button("Reschedule all reminders") {
                            Task { await NotificationManager.rescheduleAll(habits) }
                        }
                    }
                } header: {
                    Text("Reminders")
                } footer: {
                    Text("Set a reminder time for each habit from its Edit screen.")
                }

                Section {
                    ShareLink(item: HabitsExport(habits: habits),
                              preview: SharePreview("Habits export", image: Image(systemName: "doc.text"))) {
                        Label("Export data as JSON", systemImage: "square.and.arrow.up")
                    }
                    .disabled(habits.isEmpty)
                } header: {
                    Text("Your data")
                } footer: {
                    Text("Your habits are stored only on this iPhone. Export a copy now and then so you never lose your history.")
                }

                Section("About") {
                    LabeledContent("Habits", value: "\(habits.count)")
                    LabeledContent("Total check-ins", value: "\(habits.reduce(0) { $0 + ($1.completions?.count ?? 0) })")
                    LabeledContent("Version", value: Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")
                }
            }
            .navigationTitle("Settings")
            .task { await refresh() }
            .onChange(of: scenePhase) { _, phase in
                if phase == .active { Task { await refresh() } }
            }
        }
    }

    private var statusText: String {
        switch status {
        case .authorized, .provisional, .ephemeral: "On"
        case .denied: "Off"
        case .notDetermined: "Not set up"
        @unknown default: "Unknown"
        }
    }

    private func refresh() async {
        status = await NotificationManager.authorizationStatus()
    }
}

// MARK: - Export

/// A JSON file of every habit and the days it was done, for sharing via the share sheet.
struct HabitsExport: Transferable {
    let data: Data

    init(habits: [Habit]) {
        let records = habits.map { habit in
            ExportedHabit(
                name: habit.name,
                emoji: habit.emoji,
                color: habit.colorHex,
                scheduledWeekdays: habit.scheduledWeekdays,
                reminderTime: habit.reminderTime.map {
                    $0.formatted(.dateTime.hour(.twoDigits(amPM: .omitted)).minute(.twoDigits))
                },
                createdAt: habit.createdAt,
                completedDays: habit.completedDays.sorted().map(\.key)
            )
        }
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        encoder.dateEncodingStrategy = .iso8601
        data = (try? encoder.encode(ExportFile(exportedAt: Date(), habits: records))) ?? Data()
    }

    static var transferRepresentation: some TransferRepresentation {
        DataRepresentation(exportedContentType: .json) { $0.data }
            .suggestedFileName("habits.json")
    }
}

private struct ExportFile: Codable {
    let exportedAt: Date
    let habits: [ExportedHabit]
}

private struct ExportedHabit: Codable {
    let name: String
    let emoji: String
    let color: String
    let scheduledWeekdays: [Int]
    let reminderTime: String?
    let createdAt: Date
    let completedDays: [String]
}
