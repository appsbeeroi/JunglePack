import UIKit

enum TakenType: String, Identifiable, CaseIterable {

    var id: Self {
        self
    }

    case taken = "Taken"
    case noTaken = "No taken"

    var icon: ImageResource {
        switch self {
            case .taken:
                    .Images.Gear.taken
            case .noTaken:
                    .Images.Gear.noTaken
        }
    }
}
