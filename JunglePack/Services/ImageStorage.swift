import UIKit

final class ImageStorage {
    
    static let shared = ImageStorage()
    
    private let directoryName = "ImageStorage"
    private let fileManager = FileManager.default
    private let baseURL: URL
    
    private init() {
        let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
        baseURL = documentsURL.appendingPathComponent(directoryName, isDirectory: true)
        createDirectoryIfNeeded()
    }
        
    private func createDirectoryIfNeeded() {
        var isDir: ObjCBool = false
        if !fileManager.fileExists(atPath: baseURL.path, isDirectory: &isDir) || !isDir.boolValue {
            do {
                try fileManager.createDirectory(at: baseURL, withIntermediateDirectories: true)
                print("📁✅ Created directory at \(baseURL.path)")
            } catch {
                print("📁❌ Failed to create directory: \(error.localizedDescription)")
            }
        }
    }
    
    private func fileURL(for id: UUID) -> URL {
        baseURL.appendingPathComponent("\(id.uuidString).png")
    }
}

extension ImageStorage {
    
    @discardableResult
    func save(_ image: UIImage, with id: UUID) async -> UUID? {
        let fileURL = fileURL(for: id)
        
        guard let data = image.pngData() else {
            return nil
        }
        
        do {
            try data.write(to: fileURL, options: .atomic)
            return id
        } catch {
            return nil
        }
    }
    
    func loadImage(with id: UUID) async -> UIImage? {
        let fileURL = fileURL(for: id)
        
        guard fileManager.fileExists(atPath: fileURL.path) else {
            return nil
        }
        
        return UIImage(contentsOfFile: fileURL.path)
    }
    
    func deleteImage(with id: UUID) async {
        let fileURL = fileURL(for: id)
        
        guard fileManager.fileExists(atPath: fileURL.path) else {
            return
        }
        
        do {
            try fileManager.removeItem(at: fileURL)
        } catch {
            print("🗑️❌ Failed to delete image: \(error.localizedDescription)")
        }
    }
    
    func imageExists(for id: UUID) -> Bool {
        fileManager.fileExists(atPath: fileURL(for: id).path)
    }
}
