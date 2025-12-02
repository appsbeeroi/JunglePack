import Foundation
import Combine

final class TravelViewModel: ObservableObject {

    private let dataService = DataService.shared
    
    @Published var navigationPath = [TravelScreen]()
    
    @Published private(set) var travels = [Travel]()
    
    func prefetch() {
        Task {
            let objects = await self.dataService.load([Travel].self, for: .travel) ?? []
            
            await MainActor.run {
                self.travels = objects
            }
        }
    }
    
    func save(_ travel: Travel) {
        Task {
            var objects = await self.dataService.load([Travel].self, for: .travel) ?? []
            
            if let index = objects.firstIndex(where: { $0.id == travel.id }) {
                objects[index] = travel
            } else {
                objects.append(travel)
            }
            
            await self.dataService.save(objects, for: .travel)
            
            await MainActor.run {
                self.navigationPath.removeAll()
            }
        }
    }
    
    func remove(_ travel: Travel) {
        Task {
            var objects = await self.dataService.load([Travel].self, for: .travel) ?? []
            
            if let index = objects.firstIndex(where: { $0.id == travel.id }) {
                objects.remove(at: index)
            }
            
            await self.dataService.save(objects, for: .travel)
            
            await MainActor.run {
                self.navigationPath.removeAll()
            }
        }
    }
}
