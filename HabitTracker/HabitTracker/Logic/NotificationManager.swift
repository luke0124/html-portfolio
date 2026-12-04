import Foundation
import UserNotifications

/// Schedules repeating local reminders: one per scheduled weekday per habit.
@MainActor
enum NotificationManager {

    private static var center: UNUserNotificationCenter { .current() }

    /// Asks for permission if it hasn't been asked yet. Returns whether reminders may be shown.
    @discardableResult
    static func requestPermission() async -> Bool {
        let settings = await center.notificationSettings()
        switch settings.authorizationStatus {
        case .authorized, .provisional, .ephemeral:
            return true
        case .denied:
            return false
        case .notDetermined:
            return (try? await center.requestAuthorization(options: [.alert, .sound, .badge])) ?? false
        @unknown default:
            return false
        }
    }

    static func authorizationStatus() async -> UNAuthorizationStatus {
        await center.notificationSettings().authorizationStatus
    }

    /// Replaces any reminders for this habit with ones matching its current settings.
    static func update(for habit: Habit) async {
        let id = habit.id
        let name = habit.name
        let emoji = habit.emoji
        let weekdays = habit.scheduledWeekdays
        let time = habit.reminderTime

        removeReminders(for: id)
        guard let time else { return }
        guard await requestPermission() else { return }

        let hm = Calendar.current.dateComponents([.hour, .minute], from: time)
        for weekday in weekdays {
            var components = DateComponents()
            components.weekday = weekday
            components.hour = hm.hour
            components.minute = hm.minute

            let content = UNMutableNotificationContent()
            content.title = "\(emoji) \(name)"
            content.body = "Time for your habit. Keep the streak going!"
            content.sound = .default

            let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)
            let request = UNNotificationRequest(identifier: identifier(id, weekday), content: content, trigger: trigger)
            try? await center.add(request)
        }
    }

    static func removeReminders(for habitID: UUID) {
        center.removePendingNotificationRequests(withIdentifiers: (1...7).map { identifier(habitID, $0) })
    }

    /// Rebuilds every reminder, e.g. after permission is granted in Settings.
    static func rescheduleAll(_ habits: [Habit]) async {
        center.removeAllPendingNotificationRequests()
        for habit in habits {
            await update(for: habit)
        }
    }

    private static func identifier(_ id: UUID, _ weekday: Int) -> String {
        "habit-\(id.uuidString)-\(weekday)"
    }
}
