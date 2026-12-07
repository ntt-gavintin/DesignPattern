import SwiftUI
import UserNotifications

/// Demonstrates the "Notifications" pattern: requesting permission and
/// scheduling a local, time-based notification.
struct NotificationsView: View {
    @State private var authorizationStatus: UNAuthorizationStatus = .notDetermined
    @State private var scheduled = false
    @State private var errorMessage: String?

    var body: some View {
        Form {
            Section("Permission") {
                LabeledContent("Status", value: statusText)
                Button("Request Permission") {
                    Task { await requestAuthorization() }
                }
                .disabled(authorizationStatus == .authorized)
            }

            Section {
                Button("Schedule in 5 Seconds", systemImage: "bell.badge") {
                    Task { await scheduleNotification() }
                }
                .disabled(authorizationStatus != .authorized)
            } footer: {
                if scheduled {
                    Label("Notification scheduled for 5 seconds from now.",
                          systemImage: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                } else {
                    Text("Local notifications are delivered by the system, even when the app is in the background, once permission is granted.")
                }
            }

            if let errorMessage {
                Section {
                    Label(errorMessage, systemImage: "exclamationmark.triangle.fill")
                        .foregroundStyle(.orange)
                }
            }
        }
        .task { await refreshStatus() }
    }

    private var statusText: String {
        switch authorizationStatus {
        case .authorized: "Authorized"
        case .denied: "Denied"
        case .provisional: "Provisional"
        case .ephemeral: "Ephemeral"
        case .notDetermined: "Not Determined"
        @unknown default: "Unknown"
        }
    }

    private func refreshStatus() async {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        authorizationStatus = settings.authorizationStatus
    }

    private func requestAuthorization() async {
        do {
            let granted = try await UNUserNotificationCenter.current()
                .requestAuthorization(options: [.alert, .sound, .badge])
            await refreshStatus()
            if !granted { errorMessage = "Permission was not granted." }
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func scheduleNotification() async {
        let content = UNMutableNotificationContent()
        content.title = "Design Patterns"
        content.body = "This is a scheduled local notification."
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 5, repeats: false)
        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: trigger
        )
        do {
            try await UNUserNotificationCenter.current().add(request)
            scheduled = true
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

#Preview {
    NavigationStack { NotificationsView() }
}
