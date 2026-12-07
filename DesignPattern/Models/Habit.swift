import Foundation

/// A single habit the user is tracking, along with the days it has been completed.
struct Habit: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String
    var symbolName: String
    var colorHex: String
    /// Normalized (start-of-day) dates on which the habit was completed.
    var completedDates: Set<Date>

    init(
        id: UUID = UUID(),
        name: String,
        symbolName: String = "checkmark.circle.fill",
        colorHex: String = "#34C759",
        completedDates: Set<Date> = []
    ) {
        self.id = id
        self.name = name
        self.symbolName = symbolName
        self.colorHex = colorHex
        self.completedDates = completedDates
    }
}

extension Habit {
    private static let calendar = Calendar(identifier: .gregorian)

    /// True when the habit has been completed on the current day.
    var isCompletedToday: Bool {
        completedDates.contains(Self.calendar.startOfDay(for: .now))
    }

    /// The current streak of consecutive completed days ending today (or yesterday).
    var currentStreak: Int {
        let today = Self.calendar.startOfDay(for: .now)
        // If today isn't done yet, a streak can still run through yesterday.
        var day = isCompletedToday ? today : Self.calendar.date(byAdding: .day, value: -1, to: today)!
        var streak = 0
        while completedDates.contains(day) {
            streak += 1
            guard let previous = Self.calendar.date(byAdding: .day, value: -1, to: day) else { break }
            day = previous
        }
        return streak
    }
}
