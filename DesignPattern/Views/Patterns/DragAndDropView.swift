import SwiftUI
import UniformTypeIdentifiers

/// Demonstrates the "Drag and drop" pattern: reordering rows within a list
/// using native drag-and-drop.
struct DragAndDropView: View {
    @State private var items: [String] = [
        "Review the design", "Write unit tests", "Ship the build",
        "Update the docs", "Celebrate 🎉",
    ]
    @State private var draggingItem: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Drag any row onto another to reorder it.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .padding(.horizontal)

            List {
                ForEach(items, id: \.self) { item in
                    Label(item, systemImage: "line.3.horizontal")
                        .listRowSeparator(.hidden)
                        .padding(12)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(.tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
                        .opacity(item == draggingItem ? 0.4 : 1)
                        .onDrag {
                            draggingItem = item
                            return NSItemProvider(object: item as NSString)
                        }
                        .onDrop(of: [.text], delegate: DropReorderDelegate(
                            target: item, items: $items, draggingItem: $draggingItem
                        ))
                }
            }
            .listStyle(.plain)
        }
        .padding(.vertical)
    }
}

/// Handles dropping the dragged item onto a target to reorder the collection.
private struct DropReorderDelegate: DropDelegate {
    let target: String
    @Binding var items: [String]
    @Binding var draggingItem: String?

    func dropEntered(info: DropInfo) {
        guard
            let draggingItem,
            draggingItem != target,
            let fromIndex = items.firstIndex(of: draggingItem),
            let toIndex = items.firstIndex(of: target)
        else { return }
        withAnimation {
            items.move(
                fromOffsets: IndexSet(integer: fromIndex),
                toOffset: toIndex > fromIndex ? toIndex + 1 : toIndex
            )
        }
    }

    func performDrop(info: DropInfo) -> Bool {
        draggingItem = nil
        return true
    }
}

#Preview {
    NavigationStack { DragAndDropView() }
}

