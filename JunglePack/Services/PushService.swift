import UserNotifications

enum PushServiceStatus {
    case authorized
    case denied
    case notDetermined
}

final class PushService {
    
    static let shared = PushService()
    private init() {}
    
    var currentStatus: PushServiceStatus {
        get async {
            let center = UNUserNotificationCenter.current()
            let settings = await center.notificationSettings()
            
            switch settings.authorizationStatus {
                case .authorized, .provisional:
                    return .authorized
                case .denied:
                    return .denied
                case .notDetermined:
                    return .notDetermined
                default:
                    return .denied
            }
        }
    }
    
    @discardableResult
    func requestAuthorization() async -> Bool {
        do {
            let center = UNUserNotificationCenter.current()
            let granted = try await center.requestAuthorization(options: [.alert, .badge, .sound])
            return granted
        } catch {
            debugPrint("⚠️ NotificationPermissionManager: Request failed — \(error.localizedDescription)")
            return false
        }
    }
}
