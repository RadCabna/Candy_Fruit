

import SwiftUI

struct YouWin: View {
    @AppStorage("sound") var sound = false
    @AppStorage("vibrations") var vibrations = false
    @EnvironmentObject var coordinator: Coordinator
    @AppStorage("levelNumber") var levelNumber = 1
    @AppStorage("coinCount") var coinCount: Int = 0
    @State private var fireworksScake: CGFloat = 0.3
    var body: some View {
        ZStack {
            Color.black.opacity(0.3).ignoresSafeArea()
            Image(.winFrame)
                .resizable()
                .scaledToFit()
                .frame(height: screenHeight*0.35)
                .overlay(
                    ZStack {
                        Text("+50")
                            .font(Font.custom("Gotham", size: screenHeight*0.03))
                            .fontWeight(.bold)
                            .foregroundStyle(Color.white)
                            .offset(x: screenHeight*0.05 ,y: -screenHeight*0.073)
                        VStack {
                            Image(.nextLevelButton)
                                .resizable()
                                .scaledToFit()
                                .frame(height: screenHeight*0.085)
                                .onTapGesture {
                                    coinCount += 50
                                    levelNumber += 1
                                    coordinator.navigate(to: .settings)
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.001) {
                                        coordinator.navigate(to: .game)
                                    }
                                }
                            Image(.mainMenuButton)
                                .resizable()
                                .scaledToFit()
                                .frame(height: screenHeight*0.085)
                                .onTapGesture {
                                    coinCount += 50
                                    levelNumber += 1
                                    coordinator.navigate(to: .mainMenu)
                                }
                        }
                        .offset(y: screenHeight*0.06)
                    }
                )
            ZStack {
                Image(.fireworks)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight*0.4)
                    .scaleEffect(x: fireworksScake, y: fireworksScake)
                Image(.apple)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight*0.15)
            }
            .offset(x: screenWidth*0.4, y: screenHeight*0.42)
            ZStack {
                Image(.fireworks1)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight*0.4)
                    .scaleEffect(x: fireworksScake, y: fireworksScake)
                Image(.berry1)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight*0.15)
            }
            .offset(x: -screenWidth*0.4, y: -screenHeight*0.42)
            Image(.berry2)
                .resizable()
                .scaledToFit()
                .frame(height: screenHeight*0.15)
                .offset(x: screenWidth*0.35, y: -screenHeight*0.4)
            Image(.berry3)
                .resizable()
                .scaledToFit()
                .frame(height: screenHeight*0.15)
                .offset(x: -screenWidth*0.35, y: screenHeight*0.4)
        }
        
        .onAppear {
            fireworksAnimation()
            if sound {
                SoundManager.instance.playSound(sound: "winSound")
            }
        }
        
    }
    
    func fireworksAnimation() {
        withAnimation(Animation.easeInOut(duration: 3)) {
            fireworksScake = 1
        }
    }
    
}

#Preview {
    YouWin()
}
