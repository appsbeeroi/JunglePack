import SwiftUI

struct GearList: View {
    
    @StateObject private var viewModel = GearListViewModel()
    
    @Binding var hasTabBar: Bool
    
    var body: some View {
        NavigationStack(path: $viewModel.navigationPath) {
            ZStack {
                Image(.Images.baseBG)
                    .scaleAndClip()
                
                VStack {
                    navigation
                    
                    let filteredData = viewModel.gears.filter { !$0.isCompleted }
                    
                    if filteredData.isEmpty {
                        stumb
                    } else {
                        gears
                    }
                }
                .frame(maxHeight: .infinity, alignment: .top)
                .padding(.top, 20)
            }
            .onAppear { handleAppear() }
            .animation(.default, value: viewModel.gears)
            .navigationDestination(for: GearScreen.self) { screen in
                switch screen {
                    case .add(let gear):
                        AddGearView(gear: gear)
                    case .detail(let gear):
                        GearDetailView(gear: gear)
                    case .history:
                        GearHistory()
                }
            }
        }
        .environmentObject(viewModel)
    }
    
    private var navigation: some View {
        HStack {
            Image(.Images.table)
                .resizable()
                .scaledToFit()
                .frame(width: 270, height: 108)
                .overlay {
                    Text("Gear List")
                        .font(.rametto(size: 30))
                        .foregroundStyle(.white)
                        .offset(y: 10)
                }
            
            Button {
                hasTabBar = false
                viewModel.navigationPath.append(.history)
            } label: {
                Image(.Images.Buttons.history)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 66, height: 66)
                    .offset(y: 5)
            }
        }
    }
    
    private var stumb: some View {
        VStack {
            StumbView(text: "No gears added yet")
            addButton
        }
        .frame(maxHeight: .infinity)
        .padding(.horizontal, 20)
        .padding(.bottom, 110)
    }
    
    private var addButton: some View {
        Button {
            hasTabBar = false 
            viewModel.navigationPath.append(.add(Gear(isTrue: true)))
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
    
    private var gears: some View {
        VStack {
            ScrollView(showsIndicators: false) {
                LazyVStack(spacing: 8) {
                    ForEach(viewModel.gears.filter({ !$0.isCompleted }), id: \.self) { gear in
                        GearCellView(gear: gear) {
                            hasTabBar = false
                            viewModel.navigationPath.append(.detail(gear))
                        } completeAction: {
                            viewModel.complete(gear)
                        }
                    }
                }
                .padding(12)
                .background(.jpBrown)
                .cornerRadius(20)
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
    GearList(hasTabBar: .constant(false))
}


