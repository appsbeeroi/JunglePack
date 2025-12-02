import SwiftUI

struct InputTextField: View {
    
    let placeholder: String
    
    @Binding var text: String
    
    @FocusState.Binding var isFocused: Bool
    
    var body: some View {
        HStack {
            TextField("", text: $text, prompt: Text(placeholder)
                .foregroundColor(.white.opacity(0.5))
            )
            .font(.rametto(size: 20))
            .foregroundStyle(.white)
            .focused($isFocused)
            
            if text != "" {
                Button {
                    text = ""
                    isFocused = false
                } label: {
                    Image(systemName: "multiply")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundStyle(.white.opacity(0.5))
                }
            }
        }
        .frame(height: 77)
        .padding(.horizontal, 12)
        .background(.jpLightBrown)
        .cornerRadius(20)
    }
}
