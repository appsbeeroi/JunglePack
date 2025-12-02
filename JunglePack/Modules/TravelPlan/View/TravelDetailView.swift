import SwiftUI

struct TravelDetailView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @EnvironmentObject var viewModel: TravelViewModel
    
    @State var travel: Travel
    
    @State private var isShowRemoveAlert = false
    
    var body: some View {
        ZStack {
            Image(.Images.baseBG)
                .scaleAndClip()
            
            VStack {
                navigation
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 8) {
                        VStack(spacing : 23) {
                            date
                            duration
                            name
                            destination
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 24)
                        .padding(.horizontal, 12)
                        .background(Color(hex: "5D3003"))
                        .cornerRadius(20)
                        .padding(.horizontal, 20)
                        
                        participants
                    }
                }
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .padding(.top, 20)
        }
        .navigationBarBackButtonHidden()
        .alert("Are you sure?", isPresented: $isShowRemoveAlert) {
            Button("Yes", role: .destructive) {
                viewModel.remove(travel)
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
                    viewModel.navigationPath.append(.add(travel))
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
        Image(.Images.table)
            .resizable()
            .scaledToFit()
            .overlay {
                HStack {
                    Image(.Images.Buttons.calendar)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 48, height: 48)
                    
                    let startDate = travel.startDate.formatted(.dateTime.year(.twoDigits).month(.twoDigits).day())
                    let endDate = travel.endDate.formatted(.dateTime.year(.twoDigits).month(.twoDigits).day())
                    
                    Text(startDate + "-" + endDate)
                        .font(.rametto(size: 20))
                        .foregroundStyle(.white)
                }
                .offset(y: 10)
            }
    }
    
    private var duration: some View {
        VStack {
            Text("Duration (days)")
                .font(.rametto(size: 15))
            
            Text(travel.duration)
                .font(.rametto(size: 40))
        }
        .padding(.vertical, 15)
        .padding(.horizontal, 30)
        .foregroundStyle(.white)
        .background(.jpLightBrown)
        .cornerRadius(20)
    }
    
    private var name: some View {
        Text(travel.name)
            .frame(maxWidth: .infinity, alignment: .leading)
            .font(.rametto(size: 25))
            .foregroundStyle(.white)
            .lineLimit(2)
            .multilineTextAlignment(.leading)
            .minimumScaleFactor(0.8)
    }
    
    private var destination: some View {
        VStack {
            Text("Destination")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.rametto(size: 15))
                .foregroundStyle(.white.opacity(0.5))
            
            Text(travel.destination)
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.rametto(size: 19))
                .foregroundStyle(.white)
        }
    }
    
    private var participants: some View {
        VStack(spacing: 8) {
            Text("Participants")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.rametto(size: 20))
            
            VStack(spacing: 4) {
                ForEach(Array(travel.participants.enumerated()), id: \.offset) { index, name in
                    Text("\(index + 1). \(name)")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.rametto(size: 16))
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .padding(.horizontal, 12)
        .background(Color(hex: "5D3003"))
        .foregroundStyle(.white)
        .cornerRadius(20)
        .padding(.horizontal, 20)
    }
}

#Preview {
    TravelDetailView(travel: Travel(isTrue: false))
}


