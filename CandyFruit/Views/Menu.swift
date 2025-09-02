
import SwiftUI

struct Menu: View {
    @EnvironmentObject var lifeManager: LifeManager
    @EnvironmentObject var coordinator: Coordinator
    @AppStorage("sound") var sound = false
    @AppStorage("menuChange") var menuChange = false
    @State private var showNoLife = false
    @State private var blackOpacity: CGFloat = 0
    @State private var elementsOffset: CGFloat = 1
    var body: some View {
        ZStack {
            Backgrounds(backgroundNumber: 2)
            
            TopBar(lifeManager: lifeManager)
            
            BottomTabBar(menuSelected: .constant(1))
            
            VStack {
                Image(.gameLogo)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight*0.35)
                    .offset(x: screenWidth*elementsOffset)
                Spacer()
                    .frame(height: screenHeight*0.1)
                Image(.startButton)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight*0.13)
                    .offset(x: -screenWidth*elementsOffset)
                    .onTapGesture {
                        //                        lifeManager.$lifeCount.wrappedValue -= 1
                        if lifeManager.$lifeCount.wrappedValue > 0 {
                            coordinator.navigate(to: .game)
                        } else {
                            showNoLife.toggle()
                        }
                    }
            }
            Color.black.opacity(blackOpacity)
            if showNoLife {
                NoLife(lifeManager: lifeManager, showNoLife: $showNoLife)
            }
        }
        .ignoresSafeArea()
        
        .onChange(of: showNoLife) { _ in
            if showNoLife {
                showShadow()
            } else {
                hideShadow()
            }
        }
        
        .onChange(of: menuChange) { _ in
            hideElements()
        }
        
        .onAppear {
            showElements()
            if sound {
                SoundManager.instance.stopAllSounds()
                SoundManager.instance.playSound(sound: "music")
            } else {
                SoundManager.instance.stopAllSounds()
            }
        }
    }
    
    func showElements() {
        withAnimation(Animation.easeInOut(duration: 0.3)) {
            elementsOffset = 0
        }
    }
    
    func hideElements() {
        withAnimation(Animation.easeInOut(duration: 0.3)) {
            elementsOffset = 1
        }
    }
    
    func showShadow() {
        withAnimation(Animation.easeInOut(duration: 0.4)) {
            blackOpacity = 0.4
        }
    }
    
    func hideShadow() {
        withAnimation(Animation.easeInOut(duration: 0.4)) {
            blackOpacity = 0
        }
    }
    
}

#Preview {
    Menu()
        .environmentObject(LifeManager())
}
