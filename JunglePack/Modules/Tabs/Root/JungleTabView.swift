import SwiftUI

struct JungleTabView: View {
    
    @State private var actualIndex = 0
    @State private var hasTabBar = true
    
    init() {
        UITabBar.appearance().isHidden = true
    }
    
    var body: some View {
        ZStack {
            TabView(selection: $actualIndex) {
                GearList(hasTabBar: $hasTabBar)
                    .tag(0)
                
                TravelPlanView(hasTabBar: $hasTabBar)
                    .tag(1)
                
                JournalView(hasTabBar: $hasTabBar)
                    .tag(2)
                
                SettingsView(hasTabBar: $hasTabBar)
                    .tag(3)
            }
            
            VStack {
                if hasTabBar {
                    HStack {
                        ForEach(TabVieState.allCases) { state in
                            VStack {
                                Button {
                                    actualIndex = state.rawValue
                                } label: {
                                    Image(state.icon)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(
                                            width: state.rawValue == actualIndex ? 104 : 68,
                                            height: state.rawValue == actualIndex ? 104 : 68
                                        )
                                        .animation(.easeInOut.delay(0.3), value: actualIndex)
                                }
                            }
                            .frame(height: 104, alignment: .bottom)
                        }
                    }
                    .padding(.horizontal, 30)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .frame(maxHeight: .infinity, alignment: .bottom)
            .animation(.smooth, value: hasTabBar)
        }
    }
}

#Preview {
    JungleTabView()
}



