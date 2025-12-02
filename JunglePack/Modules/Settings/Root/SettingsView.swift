import SwiftUI

struct SettingsView: View {
    
    @AppStorage("hasNotification") var hasNotification = false
    
    @Binding var hasTabBar: Bool
    
    @State private var isShowWeb: Bool = false
    @State private var isShowErrorAlert: Bool = false
    @State private var isShowRemoveAlert: Bool = false
    @State private var isOn: Bool  = false
    
    @State private var isShowRemoveLabel: Bool = false
    
    var body: some View {
        ZStack {
            Image(.Images.baseBG)
                .scaleAndClip()
            
            VStack {
                navigation
                
                VStack(spacing: 12) {
                    Button {
                        hasTabBar = false 
                        isShowWeb.toggle()
                    } label: {
                        HStack {
                            Text("About the app")
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .font(.rametto(size: 20))
                                .foregroundStyle(.white)
                            
                            Image(systemName: "chevron.forward")
                                .font(.system(size: 20, weight: .medium))
                                .foregroundStyle(.white)
                        }
                        .frame(height: 44)
                    }
                    
                    RoundedRectangle(cornerRadius: 20)
                        .frame(height: 1)
                        .foregroundStyle(.white.opacity(0.3))
                    
                    Button {
                        isShowRemoveAlert.toggle()
                    } label: {
                        HStack {
                            Text("History")
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .font(.rametto(size: 20))
                                .foregroundStyle(.white)
                            
                            if isShowRemoveLabel {
                                Text("Clear")
                                    .frame(width: 90, height: 26)
                                    .font(.rametto(size: 25))
                                    .foregroundStyle(.white)
                                    .background(.red)
                                    .cornerRadius(20)
                                    .fixedSize(horizontal: true, vertical: false)
                                    .onAppear {
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                                            isShowRemoveLabel = false
                                        }
                                    }
                            }
                        }
                        .frame(height: 44)
                    }
                    
                    RoundedRectangle(cornerRadius: 20)
                        .frame(height: 1)
                        .foregroundStyle(.white.opacity(0.3))
                    
                    
                    HStack {
                        Text("Notifications")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .font(.rametto(size: 20))
                            .foregroundStyle(.white)
                        
                        Toggle(isOn: $isOn) {}
                            .labelsHidden()
                            .tint(.jpYellow)
                    }
                    .frame(height: 44)
                }
                .padding(.vertical, 27)
                .padding(.horizontal, 20)
                .background(.jpLightBrown)
                .cornerRadius(20)
                .overlay {
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(.jpBrown, lineWidth: 3)
                }
                .padding(.horizontal, 20)
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .padding(.top, 20)
            .animation(.default, value: isShowRemoveLabel)
            
            #warning("ссылка")
            if isShowWeb,
               let url = URL(string: "https://www.apple.com") {
                WebView(url: url) {
                    hasTabBar = true
                    isShowWeb = false
                }
                .ignoresSafeArea(edges: [.bottom])
            }
        }
        .onAppear {
            isOn = hasNotification
        }
        .alert("Are you sure you want to delete all the data?", isPresented: $isShowRemoveAlert) {
            Button("Yes", role: .destructive) {
                Task {
                    DataService.shared.deleteAllTheData()
                    isShowRemoveLabel = true
                }
            }
        }
        .alert("The permission denied. Please go to settings and turn it on", isPresented: $isShowErrorAlert) {
            Button("OK") {
                
            }
            
            Button("NO") {
                isOn = false
            }
        }
        .onChange(of: isOn) { isOn in
            if isOn {
                Task {
                    let status = await PushService.shared.currentStatus
                    
                    switch status {
                        case .authorized:
                            hasNotification = true
                        case .denied:
                            isShowErrorAlert.toggle()
                        case .notDetermined:
                            await PushService.shared.requestAuthorization()
                    }
                }
            } else {
                hasNotification = false
            }
        }
    }
    
    private var navigation: some View {
        Image(.Images.table)
            .resizable()
            .scaledToFit()
            .padding(.horizontal, 50)
            .overlay {
                Text("Settings")
                    .font(.rametto(size: 30))
                    .foregroundStyle(.white)
                    .offset(y: 10)
            }
    }
}

#Preview {
    SettingsView(hasTabBar: .constant(false))
}
