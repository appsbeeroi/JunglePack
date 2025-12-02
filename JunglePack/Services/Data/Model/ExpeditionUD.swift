import Foundation

struct ExpeditionUD: Codable {
    let id: UUID
    let name: String
    let date: Date
    let place: String
    let impression: String
    let notes: String
    
    init(_ expedition: Expedition) {
        self.id = expedition.id
        self.name = expedition.name
        self.date = expedition.date
        self.place = expedition.place
        self.impression = expedition.impression
        self.notes = expedition.notes
    }
}
