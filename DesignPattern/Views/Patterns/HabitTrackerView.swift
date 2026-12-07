import SwiftUI

/// A complete mini-app that combines several patterns at once: data entry,
/// lists, feedback, and persistence. Reuses `HabitStore`, `HabitRow`, and
/// `AddHabitView`.
struct HabitTrackerView: View {
    @State private var store = HabitStore()
    @State private var isPresentingAddHabit = false

    var body: some View {
        Group {
            if store.habits.isEmpty {
                ContentUnavailableView {
                    Label("No Habits Yet", systemImage: "checklist")
                } description: {
                    Text("Tap the plus button to start tracking your first habit.")
                }
            } else {
                List {
                    ForEach(store.habits) { habit in
                        HabitRow(habit: habit) {
                            store.toggleCompletion(for: habit)
                        }
                    }
                    .onDelete { indexSet in
                        for index in indexSet {
                            store.delete(store.habits[index])
                        }
                    }
                }
            }
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    isPresentingAddHabit = true
                } label: {
                    Label("Add Habit", systemImage: "plus")
                }
            }
        }
        .sheet(isPresented: $isPresentingAddHabit) {
            AddHabitView { habit in
                store.add(habit)
            }
        }
    }
}

#Preview {
    NavigationStack { HabitTrackerView() }
}
