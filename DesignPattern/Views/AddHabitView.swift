import SwiftUI

/// A sheet for creating a new habit, letting the user pick a name and color.
struct AddHabitView: View {
    @Environment(\.dismiss) private var dismiss
    let onAdd: (Habit) -> Void

    @State private var name = ""
    @State private var colorHex = "#34C759"

    private let availableColors = [
        "#34C759", "#007AFF", "#FF9500", "#FF3B30",
        "#AF52DE", "#FF2D55", "#5AC8FA", "#5856D6",
    ]

    var body: some View {
        NavigationStack {
            Form {
                Section("Name") {
                    TextField("e.g. Drink water", text: $name)
                }
                Section("Color") {
                    colorPicker
                }
            }
            .navigationTitle("New Habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") { addHabit() }
                        .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }

    private var colorPicker: some View {
        LazyVGrid(columns: Array(repeating: GridItem(spacing: 12), count: 4), spacing: 12) {
            ForEach(availableColors, id: \.self) { hex in
                Button {
                    colorHex = hex
                } label: {
                    Circle()
                        .fill(Color(hex: hex))
                        .frame(height: 36)
                        .overlay {
                            if hex == colorHex {
                                Image(systemName: "checkmark")
                                    .font(.body.bold())
                                    .foregroundStyle(.white)
                            }
                        }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.vertical, 4)
    }

    private func addHabit() {
        let trimmed = name.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        onAdd(Habit(name: trimmed, colorHex: colorHex))
        dismiss()
    }
}

#Preview {
    AddHabitView { _ in }
}
