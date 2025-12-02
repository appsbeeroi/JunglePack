import SwiftUI

struct StumbView: View {
    
    let text: String
    
    var body: some View {
        VStack {
            Image(.Images.stumb)
                .resizable()
                .scaledToFit()
                .frame(width: 90, height: 90)
            
            Text(text)
                .frame(maxWidth: .infinity)
                .font(.rametto(size: 25))
                .foregroundStyle(.white)
        }
        .padding(.vertical, 20)
        .padding(.horizontal, 10)
        .background(.jpLightBrown)
        .cornerRadius(20)
    }
}
