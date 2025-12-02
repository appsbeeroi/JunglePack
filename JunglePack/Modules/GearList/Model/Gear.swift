import Foundation

struct Gear: Codable, Identifiable, Hashable {
    let id: UUID
    var name: String
    let date: Date
    var isTaken: Bool?
    var isCompleted: Bool
    
    var isUnlock: Bool {
        name != "" && isTaken != nil
    }
    
    init(isTrue: Bool) {
        self.id = UUID()
        self.name = isTrue ? "" : "New Gear"
        self.date = Date()
        self.isTaken = isTrue ? true : nil
        self.isCompleted = isTrue ? false : true 
    }
}
