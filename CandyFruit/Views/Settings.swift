
import SwiftUI
import SafariServices

struct Settings: View {
    @EnvironmentObject var lifeManager: LifeManager
    @AppStorage("coinCount") var coinCount: Int = 0
    @AppStorage("menuChange") var menuChange = false
    @AppStorage("sound") var sound = false
    @AppStorage("vibrations") var vibrations = false
    @State private var shopData = UserDefaults.standard.array(forKey: "shopData") as? [Int] ?? [0,0,0]
    @AppStorage("levelNumber") var levelNumber = 1
    @State private var frameOffset: CGFloat = 0.5
    @State private var showSupport = false
    
    var body: some View {
        ZStack {
            Backgrounds(backgroundNumber: 2)
            
            TopBar(lifeManager: lifeManager)
            
            ZStack {
                Image(.settingsFrame)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight*0.5)
                VStack(spacing: screenHeight*0.02) {
                    Image(.contactUsButton)
                        .resizable()
                        .scaledToFit()
                        .frame(height: screenHeight*0.09)
                        .onTapGesture {
                            showSupport.toggle()
                        }
                    Image(.resetButton)
                        .resizable()
                        .scaledToFit()
                        .frame(height: screenHeight*0.09)
                        .onTapGesture {
                            resetProgress()
                        }
                    HStack(spacing: screenHeight*0.03) {
                        ZStack {
                            Image(sound ? .settingButtonOn : .settingButtonOff)
                                .resizable()
                                .scaledToFit()
                                .frame(height: screenHeight*0.1)
                            Image(.soun)
                                .resizable()
                                .scaledToFit()
                                .frame(height: screenHeight*0.045)
                                .offset(x: -screenHeight*0.027)
                        }
                        .onTapGesture {
                            sound.toggle()
                        }
                        ZStack {
                            Image(vibrations ? .settingButtonOn : .settingButtonOff)
                                .resizable()
                                .scaledToFit()
                                .frame(height: screenHeight*0.1)
                            Image(.vib)
                                .resizable()
                                .scaledToFit()
                                .frame(height: screenHeight*0.045)
                                .offset(x: -screenHeight*0.027)
                        }
                        .onTapGesture {
                            vibrations.toggle()
                        }
                    }
                }
                .offset(y: screenHeight*0.03)
            }
            .offset(y: screenHeight*0.11 + screenHeight*frameOffset)
            
            BottomTabBar(menuSelected: .constant(2))
            
                .fullScreenCover(isPresented: $showSupport){
                            SafariView(url: URL(string: "https://sebasbiz.com/")!)
                                .edgesIgnoringSafeArea(.all)
                        }
        }
        .ignoresSafeArea()
        
        .onAppear {
            showSettings()
        }
        
        .onChange(of: menuChange) { _ in
            hideSettings()
        }
        
        .onChange(of: sound) { _ in
            if sound {
                SoundManager.instance.stopAllSounds()
                SoundManager.instance.playSound(sound: "music")
            } else {
                SoundManager.instance.stopAllSounds()
            }
        }
        
    }
    
    func resetProgress() {
        UserDefaults.standard.removeObject(forKey: "shopData")
        levelNumber = 1
        coinCount = 0
        lifeManager.$lifeCount.wrappedValue = 5
    }
    
    func showSettings() {
        withAnimation(Animation.easeInOut(duration: 0.3)) {
            frameOffset = 0
        }
    }
    
    func hideSettings() {
        withAnimation(Animation.easeInOut(duration: 0.3)) {
            frameOffset = 0.5
        }
    }
    
}

#Preview {
    Settings()
        .environmentObject(LifeManager())
}

struct SafariView: UIViewControllerRepresentable {
    let url: URL
    
    func makeUIViewController(context: Context) -> SFSafariViewController {
        let safariViewController = SFSafariViewController(url: url)
        return safariViewController
    }
    
    func updateUIViewController(_ uiViewController: SFSafariViewController, context: Context) {}
}

