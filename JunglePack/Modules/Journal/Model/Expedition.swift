import UIKit

struct Expedition: Identifiable, Hashable {
    let id: UUID
    var image: UIImage?
    var name: String
    var date: Date
    var place: String
    var impression: String
    var notes: String
    
    var isUnlock: Bool {
        name != "" && place != "" && impression != "" && notes != "" && image != nil
    }
    
    init(isTrue: Bool) {
        self.id = UUID()
        self.name = isTrue ? "" : "Mars"
        self.date = Date()
        self.image = isTrue ? nil : UIImage(resource: .Images.stumb)
        self.place = isTrue ? "" : "Red Planet"
        self.impression = isTrue ? "" : "Amazing"
        self.notes = isTrue ? "" : "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec a tortor eget elit faucibus, quis tincidunt elit ultrices. Donec a tortor eget elit faucibus, quis tincidunt elit ultrices. Donec a tortor eget elit faucibus, quis tincidunt elit ultrices."
    }
    
    init(_ ud: ExpeditionUD, image: UIImage) {
        self.id = ud.id
        self.image = image
        self.name = ud.name
        self.date = ud.date
        self.place = ud.place
        self.impression = ud.impression
        self.notes = ud.notes
    }
}
