import SwiftUI

struct JournalView: View {
    
    @StateObject private var viewModel = JournalViewModel()
    
    @Binding var hasTabBar: Bool
    
    var body: some View {
        NavigationStack(path: $viewModel.navigationPath) {
            ZStack {
                Image(.Images.baseBG)
                    .scaleAndClip()
                
                VStack {
                    navigation
                    
                    if viewModel.expeditions.isEmpty {
                        stumb
                    } else {
                        expeditions
                    }
                }
                .frame(maxHeight: .infinity, alignment: .top)
                .padding(.top, 20)
            }
            .onAppear { handleAppear() }
            .animation(.default, value: viewModel.expeditions)
            .navigationDestination(for: JournalScreen.self) { screen in
                switch screen {
                    case .add(let expedition):
                        AddExpeditionView(expedition: expedition, isDateSelected: expedition.image != nil)
                    case .detail(let expedition):
                        ExpeditionDetailView(expedition: expedition)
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
                VStack(spacing: 0) {
                    Text("Expedition")
                    Text("Journal")
                        .offset(y: -20)
                }
                .font(.rametto(size: 30))
                .foregroundStyle(.white)
                .offset(y: 15)
            }
    }
    
    private var stumb: some View {
        VStack {
            StumbView(text: "Your adventure journal is empty")
            addButton
        }
        .frame(maxHeight: .infinity)
        .padding(.horizontal, 20)
        .padding(.bottom, 110)
    }
    
    private var addButton: some View {
        Button {
            hasTabBar = false
            viewModel.navigationPath.append(.add(Expedition(isTrue: true)))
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
    
    private var expeditions: some View {
        VStack(spacing: 8) {
            ScrollView(showsIndicators: false) {
                LazyVStack(spacing: 8) {
                    ForEach(viewModel.expeditions) { expedition in
                        Button {
                            hasTabBar = false
                            viewModel.navigationPath.append(.detail(expedition))
                        } label: {
                            HStack {
                                if let image = expedition.image {
                                    Image(uiImage: image)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 120, height: 120)
                                        .cornerRadius(20)
                                }
                                
                                VStack(spacing: 6) {
                                    HStack {
                                        Image(.Images.Buttons.calendar)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 28, height: 28)
                                        
                                        let date = expedition.date.formatted(.dateTime.year()
                                            .month(.twoDigits)
                                            .day())
                                        
                                        Text(date)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .font(.rametto(size: 13))
                                            .foregroundStyle(.white)
                                        
                                    }
                                    
                                    Text(expedition.name)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .font(.rametto(size: 18))
                                        .foregroundStyle(.white)
                                        .lineLimit(2)
                                        .minimumScaleFactor(0.8)
                                }
                                .frame(maxHeight: .infinity, alignment: .top)
                            }
                            .padding(.horizontal, 7)
                            .padding(.vertical, 12)
                            .frame(height: 132)
                            .background(.jpLightBrown)
                            .cornerRadius(20)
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
        .padding(.bottom, 100)
    }
    
    private func handleAppear() {
        hasTabBar = true
        viewModel.prefetch()
    }
}

#Preview {
    JournalView(hasTabBar: .constant(false))
}
