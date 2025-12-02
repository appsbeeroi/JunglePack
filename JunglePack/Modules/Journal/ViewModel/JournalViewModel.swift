import Foundation
import Combine

final class JournalViewModel: ObservableObject {
    
    private let dataService = DataService.shared
    private let imageStorage = ImageStorage.shared
    
    @Published var navigationPath: [JournalScreen] = []
    @Published private(set) var expeditions: [Expedition] = []
    
    func prefetch() {
        Task { [weak self] in
            guard let self else { return }
            
            let objects = await self.dataService.load([ExpeditionUD].self, for: .expedition) ?? []
            
            let expeditions = await withTaskGroup(of: Expedition?.self) { group in
                for object in objects {
                    group.addTask {
                        guard let image = await self.imageStorage.loadImage(with: object.id) else { return nil }
                        
                        let expedition = await MainActor.run {
                            Expedition(object, image: image)
                        }
                        
                        return expedition
                    }
                }
                
                var expeditions: [Expedition?] = []
                
                for await expedition in group {
                    expeditions.append(expedition)
                }
                
                return expeditions.compactMap { $0 }
            }
            
            await MainActor.run {
                self.expeditions = expeditions
            }
        }
    }
    
    func save(_ expedition: Expedition) {
        Task { [weak self] in
            guard let self,
                  let image = expedition.image else { return }
            
            var objects = await self.dataService.load([ExpeditionUD].self, for: .expedition) ?? []
            
            let ud = ExpeditionUD(expedition)

            await self.imageStorage.save(image, with: expedition.id)
            
            if let index = objects.firstIndex(where: { $0.id == expedition.id }) {
                objects[index] = ud
            } else {
                objects.append(ud)
            }
            
            await self.dataService.save(objects, for: .expedition)
            
            await MainActor.run {
                self.navigationPath.removeAll()
            }
        }
    }
    
    func remove(_ expedition: Expedition) {
        Task { [weak self] in
            guard let self else { return }
            
            var objects = await self.dataService.load([ExpeditionUD].self, for: .expedition) ?? []
            
            await self.imageStorage.deleteImage(with: expedition.id)
            
            if let index = objects.firstIndex(where: { $0.id == expedition.id }) {
                objects.remove(at: index)
            }
            
            await self.dataService.save(objects, for: .expedition)
            
            await MainActor.run {
                self.navigationPath.removeAll()
            }
        }
    }
}
