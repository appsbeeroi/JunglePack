import Foundation

struct Travel: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String
    var startDate: Date
    var endDate: Date
    var destination: String
    var participants: [String]
    
    var isUnlock: Bool {
        name != "" && !participants.isEmpty && destination != ""
    }
    
    var duration: String {
        let calendar = Calendar.current
        let wholeDays = calendar.dateComponents([.day], from: startDate, to: endDate).day
        
        return (wholeDays ?? 0).formatted()
    }
    
    init(isTrue: Bool) {
        self.id = UUID()
        self.name = isTrue ? "" : "Paris"
        self.startDate = Date()
        self.endDate = Date()
        self.destination = isTrue ? "" : "Paris"
        self.participants = isTrue ? [] : ["John", "Jane"]
    }
}
