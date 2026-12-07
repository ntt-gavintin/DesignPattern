import Foundation
import Observation

/// Owns the list of habits and persists them to disk as JSON.
@Observable
final class HabitStore {
    private(set) var habits: [Habit]

    private let fileURL: URL

    init(fileName: String = "habits.json") {
        let directory = URL.applicationSupportDirectory
        try? FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        self.fileURL = directory.appending(path: fileName)
        self.habits = Self.load(from: fileURL)
    }

    // MARK: - Mutations

    func add(_ habit: Habit) {
        habits.append(habit)
        save()
    }

    func delete(_ habit: Habit) {
        habits.removeAll { $0.id == habit.id }
        save()
    }

    /// Toggles completion for the given habit on the current day.
    func toggleCompletion(for habit: Habit) {
        guard let index = habits.firstIndex(where: { $0.id == habit.id }) else { return }
        let today = Calendar(identifier: .gregorian).startOfDay(for: .now)
        if habits[index].completedDates.contains(today) {
            habits[index].completedDates.remove(today)
        } else {
            habits[index].completedDates.insert(today)
        }
        save()
    }

    // MARK: - Persistence

    private func save() {
        do {
            let data = try JSONEncoder().encode(habits)
            try data.write(to: fileURL, options: .atomic)
        } catch {
            assertionFailure("Failed to save habits: \(error)")
        }
    }

    private static func load(from url: URL) -> [Habit] {
        guard let data = try? Data(contentsOf: url) else { return [] }
        return (try? JSONDecoder().decode([Habit].self, from: data)) ?? []
    }
}
