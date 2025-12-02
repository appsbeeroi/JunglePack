import Foundation
import Combine

final class GearListViewModel: ObservableObject {
    
    private let dataService = DataService.shared
    
    @Published var navigationPath = [GearScreen]()
    
    @Published private(set) var gears = [Gear]()
    
    func prefetch() {
        Task {
            let objects = await self.dataService.load([Gear].self, for: .gear) ?? []
            
            await MainActor.run {
                self.gears = objects
            }
        }
    }
    
    func save(_ gear: Gear) {
        Task {
            var objects = await self.dataService.load([Gear].self, for: .gear) ?? []
            
            if let index = objects.firstIndex(where: { $0.id == gear.id }) {
                objects[index] = gear
            } else {
                objects.append(gear)
            }
            
            await self.dataService.save(objects, for: .gear)
            
            await MainActor.run {
                self.navigationPath.removeAll()
            }
        }
    }
    
    func remove(_ gear: Gear) {
        Task {
            var objects = await self.dataService.load([Gear].self, for: .gear) ?? []
            
            if let index = objects.firstIndex(where: { $0.id == gear.id }) {
                objects.remove(at: index)
            }
            
            await self.dataService.save(objects, for: .gear)
            
            await MainActor.run {
                self.navigationPath.removeAll()
            }
        }
    }
    
    func complete(_ gear: Gear) {
        guard let index = gears.firstIndex(where: { $0.id == gear.id }) else { return }
        gears[index].isCompleted.toggle()
                
        Task {
            await self.dataService.save(self.gears, for: .gear)
        }
    }
}
