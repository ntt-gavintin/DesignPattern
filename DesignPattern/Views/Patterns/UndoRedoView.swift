import SwiftUI
import Observation

/// A small observable model that supports undo/redo through `UndoManager`.
@Observable
final class EditableText {
    var text = "" {
        didSet {
            guard text != oldValue else { return }
            undoManager?.registerUndo(withTarget: self) { target in
                target.text = oldValue
            }
        }
    }
    private weak var undoManager: UndoManager?

    func attach(_ manager: UndoManager?) {
        undoManager = manager
    }
}

/// Demonstrates the "Undo and redo" pattern using the environment `UndoManager`,
/// wired to the system edit menu and to explicit toolbar buttons.
struct UndoRedoView: View {
    @State private var model = EditableText()
    @Environment(\.undoManager) private var undoManager

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Type in the field, then use the buttons below to undo or redo your edits.")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            TextEditor(text: $model.text)
                .font(.body)
                .frame(minHeight: 160)
                .overlay(alignment: .topLeading) {
                    if model.text.isEmpty {
                        Text("Start typing…")
                            .foregroundStyle(.tertiary)
                            .padding(.top, 8)
                            .padding(.leading, 5)
                            .allowsHitTesting(false)
                    }
                }
                .overlay {
                    RoundedRectangle(cornerRadius: 8).stroke(.quaternary)
                }

            HStack {
                Button("Undo", systemImage: "arrow.uturn.backward") {
                    undoManager?.undo()
                }
                .disabled(!(undoManager?.canUndo ?? false))

                Button("Redo", systemImage: "arrow.uturn.forward") {
                    undoManager?.redo()
                }
                .disabled(!(undoManager?.canRedo ?? false))

                Spacer()
            }
            .buttonStyle(.bordered)

            Spacer()
        }
        .padding()
        .onAppear { model.attach(undoManager) }
    }
}

#Preview {
    NavigationStack { UndoRedoView() }
}

