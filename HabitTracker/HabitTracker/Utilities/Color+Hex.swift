import SwiftUI

extension Color {
    /// Creates a colour from "#RRGGBB" or "RRGGBB". Falls back to gray if the string is invalid.
    init(hex: String) {
        let cleaned = hex.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: "#", with: "")
        guard cleaned.count == 6, let value = UInt64(cleaned, radix: 16) else {
            self = .gray
            return
        }
        self.init(
            red: Double((value >> 16) & 0xFF) / 255,
            green: Double((value >> 8) & 0xFF) / 255,
            blue: Double(value & 0xFF) / 255
        )
    }
}

enum HabitPalette {
    static let colors: [String] = [
        "#FF3B30", // red
        "#FF9500", // orange
        "#FFCC00", // yellow
        "#34C759", // green
        "#00C7BE", // mint
        "#30B0C7", // teal
        "#007AFF", // blue
        "#5856D6", // indigo
        "#AF52DE", // purple
        "#FF2D55", // pink
        "#A2845E", // brown
        "#8E8E93", // gray
    ]

    static let emojis: [String] = [
        "✅", "💧", "🏃", "🧘", "📚", "✍️", "🥗", "😴",
        "💪", "🚶", "🦷", "💊", "🧹", "🎸", "🌱", "📵",
        "☀️", "🙏", "💰", "🧠", "🚭", "🍎", "🚴", "🏊",
    ]
}
