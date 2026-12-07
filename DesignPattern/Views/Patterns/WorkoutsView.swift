import SwiftUI

/// Demonstrates the "Workouts" pattern: starting, pausing, resuming, and
/// ending a timed session with clear active-state feedback.
struct WorkoutsView: View {
    private enum State { case idle, running, paused, finished }

    @State private var state: State = .idle
    @State private var elapsed: TimeInterval = 0
    @State private var timerTask: Task<Void, Never>?

    var body: some View {
        VStack(spacing: 32) {
            Text(timeString(elapsed))
                .font(.system(size: 64, weight: .semibold, design: .rounded))
                .monospacedDigit()
                .contentTransition(.numericText())

            Text(statusText)
                .font(.headline)
                .foregroundStyle(.secondary)

            HStack(spacing: 16) {
                switch state {
                case .idle, .finished:
                    Button("Start", systemImage: "play.fill") { start() }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)
                case .running:
                    Button("Pause", systemImage: "pause.fill") { pause() }
                        .buttonStyle(.bordered)
                        .controlSize(.large)
                    Button("Finish", systemImage: "stop.fill") { finish() }
                        .buttonStyle(.borderedProminent)
                        .tint(.red)
                        .controlSize(.large)
                case .paused:
                    Button("Resume", systemImage: "play.fill") { resume() }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)
                    Button("Finish", systemImage: "stop.fill") { finish() }
                        .buttonStyle(.bordered)
                        .controlSize(.large)
                }
            }

            Spacer()
        }
        .padding(.top, 40)
        .onDisappear { timerTask?.cancel() }
    }

    private var statusText: String {
        switch state {
        case .idle: "Ready to go"
        case .running: "Active session"
        case .paused: "Paused"
        case .finished: "Session complete"
        }
    }

    private func start() {
        elapsed = 0
        state = .running
        runTimer()
    }

    private func resume() {
        state = .running
        runTimer()
    }

    private func pause() {
        state = .paused
        timerTask?.cancel()
    }

    private func finish() {
        state = .finished
        timerTask?.cancel()
        UINotificationFeedbackGenerator().notificationOccurred(.success)
    }

    private func runTimer() {
        timerTask?.cancel()
        timerTask = Task {
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(1))
                if Task.isCancelled { break }
                elapsed += 1
            }
        }
    }

    private func timeString(_ interval: TimeInterval) -> String {
        let total = Int(interval)
        return String(format: "%02d:%02d", total / 60, total % 60)
    }
}

#Preview {
    NavigationStack { WorkoutsView() }
}
