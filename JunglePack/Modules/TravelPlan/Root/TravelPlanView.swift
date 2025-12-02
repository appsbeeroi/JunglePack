import SwiftUI

struct TravelPlanView: View {
    
    @StateObject private var viewModel = TravelViewModel()
    
    @Binding var hasTabBar: Bool
    
    var body: some View {
        NavigationStack(path: $viewModel.navigationPath) {
            ZStack {
                Image(.Images.baseBG)
                    .scaleAndClip()
                
                VStack {
                    navigation
                    
                    if viewModel.travels.isEmpty {
                        stumb
                    } else {
                        travels
                    }
                }
                .frame(maxHeight: .infinity, alignment: .top)
                .padding(.top, 20)
            }
            .onAppear { handleAppear() }
            .animation(.default, value: viewModel.travels)
            .navigationDestination(for: TravelScreen.self) { screen in
                switch screen {
                    case .add(let travel):
                        AddTravelView(
                            travel: travel,
                            startDateSelected: travel.name != "",
                            endDateSelected: travel.name != ""
                        )
                    case .detail(let travel):
                        TravelDetailView(travel: travel)
                }
            }
        }
        .environmentObject(viewModel)
    }
    
    private var navigation: some View {
        Image(.Images.table)
            .resizable()
            .scaledToFit()
            .padding(.horizontal, 50)
            .overlay {
                Text("Travel Plan")
                    .font(.rametto(size: 30))
                    .foregroundStyle(.white)
                    .offset(y: 10)
            }
    }
    
    private var stumb: some View {
        VStack {
            StumbView(text: "No trips planned yet")
            addButton
        }
        .frame(maxHeight: .infinity)
        .padding(.horizontal, 20)
        .padding(.bottom, 110)
    }
    
    private var addButton: some View {
        Button {
            hasTabBar = false
            viewModel.navigationPath.append(.add(Travel(isTrue: true)))
        } label: {
            Image(.Images.shortTable)
                .resizable()
                .scaledToFit()
                .frame(width: 200, height: 100)
                .overlay {
                    Text("Add")
                        .font(.rametto(size: 28))
                        .foregroundStyle(.white)
                        .offset(y: 5)
                }
        }
    }
    
    private var travels: some View {
        VStack {
            ScrollView(showsIndicators: false) {
                LazyVStack(spacing: 8) {
                    ForEach(viewModel.travels) { travel in
                        TravelCellView(travel: travel) {
                            hasTabBar = false
                            viewModel.navigationPath.append(.detail(travel))
                        }
                    }
                }
                .padding(12)
                .background(.jpBrown)
                .cornerRadius(20)
                .padding(.top, 3)
                .padding(.horizontal, 20)
            }
            
            addButton
        }
        .padding(.bottom, 110)
    }
    
    private func handleAppear() {
        hasTabBar = true
        viewModel.prefetch()
    }
}

#Preview {
    TravelPlanView(hasTabBar: .constant(false))
}



