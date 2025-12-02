import UIKit

enum TabVieState: Int, CaseIterable, Identifiable {
    
    var id: Self {
        self
    }
    
    case gear = 0
    case travel = 1
    case journal = 2
    case settings = 3 
    
    var icon: ImageResource {
        switch self {
            case .gear:
                    .Images.TabBar.gear
            case .travel:
                    .Images.TabBar.travel
            case .journal:
                    .Images.TabBar.journal
            case .settings:
                    .Images.TabBar.settings
        }
    }
}
