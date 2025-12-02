import SwiftUI

struct GearCellView: View {
    
    @State var gear: Gear
    
    let action: () -> Void
    let completeAction: () -> Void
    
    var body: some View {
        Button {
            action()
        } label: {
            HStack {
                Button {
                    gear.isCompleted.toggle()
                } label: {
                    RoundedRectangle(cornerRadius: 13)
                        .frame(width: 48, height: 48)
                        .foregroundStyle(Color(hex: "C57120"))
                        .overlay {
                            ZStack {
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(.jpYellow, lineWidth: 4)
                                    .frame(width: 33, height: 33)
                                
                                if gear.isCompleted {
                                    Image(systemName: "checkmark")
                                        .font(.system(size: 18, weight: .bold))
                                        .foregroundStyle(.jpYellow)
                                        .transition(.scale.combined(with: .opacity))
                                }
                            }
                        }
                }
                
                Text(gear.name)
                    .font(.rametto(size: 20))
                    .foregroundStyle(.white.opacity(gear.isCompleted ? 0.5 : 1))
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                    .overlay {
                        HStack {
                            RoundedRectangle(cornerRadius: 10)
                                .frame(height: 3)
                                .frame(maxWidth: gear.isCompleted ? .infinity : 0)
                                .foregroundStyle(.white)
                                .opacity(gear.isCompleted ? 1 : 0)
                                .animation(.easeInOut(duration: 1), value: gear.isCompleted)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .frame(height: 87)
            .padding(.horizontal, 12)
            .background(
                LinearGradient(
                    colors: [Color(hex: "753D07"), Color(hex: "A7590E"), Color(hex: "753D07")],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .cornerRadius(20)
        }
        .onChange(of: gear) { gear in
            if gear.isCompleted {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    guard self.gear.isCompleted else { return }
                    completeAction()
                }
            }
        }
    }
}
