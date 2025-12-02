import Foundation

final class DataService {
    
    static let shared = DataService()
    
    private let userDefaults = UserDefaults.standard
    private let jsonEncoder = JSONEncoder()
    private let jsonDecoder = JSONDecoder()
    
    func save<T: Codable>(_ value: T, for key: DataKey) async {
        do {
            let encodedData = try jsonEncoder.encode(value)
            userDefaults.set(encodedData, forKey: key.rawValue)
        } catch {
            debugPrint("⚠️ StorageManager: Failed to encode \(T.self) — \(error.localizedDescription)")
        }
    }
    
    func load<T: Codable>(_ type: T.Type, for key: DataKey) async -> T? {
        guard let storedData = userDefaults.data(forKey: key.rawValue) else {
            return nil
        }
        
        do {
            return try jsonDecoder.decode(T.self, from: storedData)
        } catch {
            debugPrint("⚠️ StorageManager: Failed to decode \(T.self) — \(error.localizedDescription)")
            return nil
        }
    }
    
    func remove(for key: DataKey) {
        userDefaults.removeObject(forKey: key.rawValue)
    }
    
    func deleteAllTheData() {
        remove(for: .expedition)
        remove(for: .gear)
        remove(for: .travel)
    }
}
