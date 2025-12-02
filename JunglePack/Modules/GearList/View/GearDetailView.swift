import SwiftUI

struct GearDetailView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @EnvironmentObject var viewModel: GearListViewModel
    
    @State var gear: Gear
    
    @State private var isShowRemoveAlert = false
    
    var body: some View {
        ZStack {
            Image(.Images.baseBG)
                .scaleAndClip()
            
            VStack {
                navigation
                
                VStack(spacing : 23) {
                    date
                    name
                    takenStatus
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 24)
                .padding(.horizontal, 12)
                .background(.jpBrown)
                .cornerRadius(20)
                .padding(.horizontal, 20)
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .padding(.top, 20)
        }
        .navigationBarBackButtonHidden()
        .alert("Are you sure?", isPresented: $isShowRemoveAlert) {
            Button("Yes", role: .destructive) {
                viewModel.remove(gear)
            }
        }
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
            
            HStack {
                Button {
                    viewModel.navigationPath.append(.add(gear))
                } label: {
                    Image(.Images.Buttons.edit)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 75, height: 87)
                        .offset(y: -5)
                }
                
                Button {
                    isShowRemoveAlert.toggle()
                } label: {
                    Image(.Images.Buttons.remove)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 75, height: 87)
                }
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .padding(.horizontal, 20)
    }
    
    private var date: some View {
        HStack {
            Image(.Images.Buttons.calendar)
                .resizable()
                .scaledToFit()
                .frame(width: 48, height: 48)
                
            let date = gear.date.formatted(.dateTime.year().month(.twoDigits).day())
            
            Text(date)
                .font(.rametto(size: 20))
                .foregroundStyle(.white)
        }
    }
    
    private var name: some View {
        Text(gear.name)
            .frame(maxWidth: .infinity, alignment: .leading)
            .font(.rametto(size: 30))
            .foregroundStyle(.white)
            .multilineTextAlignment(.leading)
    }
    
    private var takenStatus: some View {
        HStack(spacing: 7) {
            VStack {
                let type = (gear.isTaken ?? false) ? TakenType.taken : .noTaken
                
                Image(type.icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 114, height: 109)
                    .frame(maxWidth: .infinity)
                
                Text(type.rawValue)
                    .font(.rametto(size: 17))
                    .foregroundStyle(.white)
            }
        }
    }
}

#Preview {
    GearDetailView(gear: Gear(isTrue: false))
}


