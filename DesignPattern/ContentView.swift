import SwiftUI

struct ContentView: View {
    @State private var store = HabitStore()
    @State private var isPresentingAddHabit = false

    var body: some View {
        NavigationStack {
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
            .navigationTitle("Habits")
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
}

#Preview {
    ContentView()
}
