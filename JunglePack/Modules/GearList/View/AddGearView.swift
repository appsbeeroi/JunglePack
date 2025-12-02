import SwiftUI

struct AddGearView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @EnvironmentObject var viewModel: GearListViewModel
    
    @State var gear: Gear
    
    @FocusState var isFocused: Bool
    
    var body: some View {
        ZStack {
            Image(.Images.baseBG)
                .scaleAndClip()
            
            VStack {
                navigation
                
                VStack {
                    VStack(spacing: 32) {
                        nameInput
                        takenStatus
                    }
                    .padding(.vertical, 20)
                    .padding(.horizontal, 20)
                    .background(.jpBrown)
                    .cornerRadius(21)
                    .padding(.horizontal, 20)
                    
                    Spacer()
                    
                    doneButton
                }
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .padding(.top, 20)
        }
        .navigationBarBackButtonHidden()
    }
    
    private var navigation: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image(.Images.Buttons.back)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 97, height: 74)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 20)
    }
    
    private var nameInput: some View {
        InputTextField(placeholder: "Item / Gear Name", text: $gear.name, isFocused: $isFocused)
    }
    
    private var takenStatus: some View {
        HStack(spacing: 7) {
            ForEach(TakenType.allCases) { type in
                Button {
                    gear.isTaken = type == .taken
                } label: {
                    VStack {
                        Image(type.icon)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 114, height: 109)
                            .frame(maxWidth: .infinity)
                        
                        Text(type.rawValue)
                            .font(.rametto(size: 17))
                            .foregroundStyle(.white)
                    }
                    .padding(.vertical, 12)
                    .background(.jpLightBrown.opacity(gear.isTaken == (type == .taken) ? 1 : 0.3))
                    .cornerRadius(18)
                }
            }
        }
    }
    
    private var doneButton: some View {
        Button {
            viewModel.save(gear)
        } label: {
            Image(.Images.shortTable)
                .resizable()
                .scaledToFit()
                .frame(width: 300, height: 120)
                .overlay {
                    Text("Done")
                        .font(.rametto(size: 28))
                        .foregroundStyle(.white)
                        .offset(y: 5)
                }
                .opacity(gear.isUnlock ? 1 : 0.5)
        }
        .disabled(!gear.isUnlock)
    }
}

#Preview {
    AddGearView(gear: Gear(isTrue: false))
}

