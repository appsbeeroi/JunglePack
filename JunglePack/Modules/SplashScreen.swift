import SwiftUI

struct SplashScreen: View {
    
    @Binding var hasStarted: Bool
    
    @State private var isAnimated = false
    
    var body: some View {
        ZStack {
            Image(.Images.baseBG)
                .scaleAndClip()
            
            VStack {
                Image(.Images.SplashScreen.name)
                    .resizable()
                    .scaledToFit()
                    .padding()
                    .offset(y: isAnimated ? -30 : -50)
                    .scaleEffect(isAnimated ? 1.1 : 1)
                    .animation(.easeOut(duration: 0.7).repeatForever(), value: isAnimated)
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                isAnimated = true
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                    hasStarted = true
                }
            }
        }
    }
}

#Preview {
    SplashScreen(hasStarted: .constant(false))
}
