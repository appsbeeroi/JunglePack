import SwiftUI

struct GearHistory: View {
    
    @Environment(\.dismiss) var dismiss
    
    @EnvironmentObject var viewModel: GearListViewModel
    
    var body: some View {
        ZStack {
            Image(.Images.baseBG)
                .scaleAndClip()
            
            VStack {
                navigation
                
                if viewModel.gears.filter({ $0.isCompleted }).isEmpty {
                    StumbView(text: "Still empty...")
                        .frame(maxHeight: .infinity)
                        .padding(.horizontal, 20)
                } else {
                    gears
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
    
    private var gears: some View {
        ScrollView(showsIndicators: false) {
            LazyVStack(spacing: 8) {
                ForEach(viewModel.gears.filter({ $0.isCompleted })) { gear in
                    Button {
                        viewModel.navigationPath.append(.detail(gear))
                    } label: {
                        HStack {
                            VStack(spacing: 6) {
                                Text(gear.name)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .font(.rametto(size: 20))
                                    .foregroundStyle(.white)
                                
                                HStack {
                                    Image(.Images.Buttons.calendar)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 30, height: 30)
                                    
                                    let date = gear.date.formatted(.dateTime.year().month(.twoDigits).day())
                                    
                                    Text(date)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .font(.rametto(size: 11))
                                        .foregroundStyle(.white)
                                }
                            }
                            
                            VStack(spacing: 0) {
                                Text(gear.isTaken ?? false ? "Taken" : "No taken")
                                    .font(.rametto(size: 11))
                                    .foregroundStyle(.white)
                                
                                Image(gear.isTaken ?? false ? .Images.Gear.taken : .Images.Gear.noTaken)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 34, height: 34)
                            }
                            .frame(width: 78, height: 65)
                            .background(Color(hex: "A45810"))
                            .cornerRadius(20)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .frame(height: 125)
                        .background(Color(hex: "753D07"))
                        .cornerRadius(20)
                    }
                }
            }
            .padding(.top, 5)
            .padding(.horizontal, 20)
        }
    }
}

#Preview {
    GearHistory()
        .environmentObject(GearListViewModel())
}
