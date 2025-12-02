import SwiftUI

struct ContentView: View {
    
    @State private var hasStarted = false
    
    var body: some View {
        if hasStarted {
            JungleTabView()
        } else {
            SplashScreen(hasStarted: $hasStarted)
        }
    }
}

#Preview {
    ContentView()
}

