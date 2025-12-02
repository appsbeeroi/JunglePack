import SwiftUI

struct ExpeditionDetailView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @EnvironmentObject var viewModel: JournalViewModel
    
    @State var expedition: Expedition
    
    @State private var isShowRemoveAlert = false
    
    var body: some View {
        ZStack {
            Image(.Images.baseBG)
                .scaleAndClip()
            
            VStack {
                navigation
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing : 23) {
                        date
                        image
                        name
                        place
                        impressions
                        notes
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 24)
                    .padding(.horizontal, 12)
                    .background(Color(hex: "5D3003"))
                    .cornerRadius(20)
                    .padding(.horizontal, 20)
                }
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .padding(.top, 20)
        }
        .navigationBarBackButtonHidden()
        .alert("Are you sure?", isPresented: $isShowRemoveAlert) {
            Button("Yes", role: .destructive) {
                viewModel.remove(expedition)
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
                    viewModel.navigationPath.append(.add(expedition))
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
                    
                    let date = expedition.date.formatted(.dateTime.year(.twoDigits).month(.twoDigits).day())
                    
                    Text(date)
                        .font(.rametto(size: 20))
                        .foregroundStyle(.white)
                }
                .offset(y: 10)
            }
    }
    
    private var image: some View {
        Image(uiImage: expedition.image ?? UIImage())
            .resizable()
            .scaledToFill()
            .frame(width: 200, height: 200)
            .cornerRadius(20)
    }
    private var name: some View {
        Text(expedition.name)
            .frame(maxWidth: .infinity, alignment: .leading)
            .font(.rametto(size: 25))
            .foregroundStyle(.white)
            .lineLimit(2)
            .multilineTextAlignment(.leading)
            .minimumScaleFactor(0.8)
    }
    
    private var place: some View {
        VStack {
            Text("Place")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.rametto(size: 15))
                .foregroundStyle(.white.opacity(0.5))
            
            Text(expedition.place)
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.rametto(size: 19))
                .foregroundStyle(.white)
        }
    }
    
    private var impressions: some View {
        VStack {
            Text("Impressions")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.rametto(size: 15))
                .foregroundStyle(.white.opacity(0.5))
            
            Text(expedition.impression)
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.rametto(size: 19))
                .foregroundStyle(.white)
        }
    }
    
    private var notes: some View {
        VStack {
            Text("Notes")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.rametto(size: 15))
                .foregroundStyle(.white.opacity(0.5))
            
            Text(expedition.notes)
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.rametto(size: 19))
                .foregroundStyle(.white)
        }
    }
}

#Preview {
    ExpeditionDetailView(expedition: Expedition(isTrue: false))
}
