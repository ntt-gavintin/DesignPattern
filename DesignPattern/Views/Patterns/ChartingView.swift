import SwiftUI
import Charts

/// Demonstrates the "Charting data" pattern using Swift Charts with an
/// interactive selection.
struct ChartingView: View {
    private struct Sales: Identifiable {
        let id = UUID()
        let day: String
        let amount: Int
    }

    private let data: [Sales] = [
        .init(day: "Mon", amount: 5), .init(day: "Tue", amount: 8),
        .init(day: "Wed", amount: 3), .init(day: "Thu", amount: 12),
        .init(day: "Fri", amount: 9), .init(day: "Sat", amount: 14),
        .init(day: "Sun", amount: 7),
    ]

    @State private var selectedDay: String?

    private var selected: Sales? {
        data.first { $0.day == selectedDay }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Weekly Sales")
                .font(.headline)

            if let selected {
                Text("\(selected.day): \(selected.amount) items")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            } else {
                Text("Tap a bar to see details")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Chart(data) { item in
                BarMark(
                    x: .value("Day", item.day),
                    y: .value("Amount", item.amount)
                )
                .foregroundStyle(item.day == selectedDay ? Color.accentColor : Color.secondary.opacity(0.5))
                .cornerRadius(4)
            }
            .frame(height: 260)
            .chartXSelection(value: $selectedDay)

            Spacer()
        }
        .padding()
    }
}

#Preview {
    NavigationStack { ChartingView() }
}
