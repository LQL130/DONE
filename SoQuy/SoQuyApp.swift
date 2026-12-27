import SwiftUI
import UserNotifications

@main
struct SoQuyApp: App {
    init() {
        NotificationManager.shared.requestPermissionAndScheduleDaily()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .ignoresSafeArea()
        }
    }
}

final class NotificationManager {
    static let shared = NotificationManager()

    func requestPermissionAndScheduleDaily() {
        let center = UNUserNotificationCenter.current()
        center.requestAuthorization(options: [.alert, .sound, .badge]) { granted, _ in
            guard granted else { return }
            self.scheduleDailyReminder()
        }
    }

    private func scheduleDailyReminder() {
        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: ["soquy-daily-21h"])

        let content = UNMutableNotificationContent()
        content.title = "📒 Nhắc ghi Sổ Quỹ hôm nay"
        content.body = "Dành 1 phút ghi lại khoản thu/chi hôm nay để báo cáo tuần chính xác nhé!"
        content.sound = .default

        var dateComponents = DateComponents()
        dateComponents.hour = 21
        dateComponents.minute = 0

        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(
            identifier: "soquy-daily-21h",
            content: content,
            trigger: trigger
        )
        center.add(request, withCompletionHandler: nil)
    }
}
