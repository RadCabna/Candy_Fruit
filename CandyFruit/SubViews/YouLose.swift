
import SwiftUI

struct YouLose: View {
    @EnvironmentObject var coordinator: Coordinator
    @EnvironmentObject var lifeManager: LifeManager
    @AppStorage("sound") var sound = false
    @AppStorage("vibrations") var vibrations = false
    var body: some View {
        ZStack {
            Color.black.opacity(0.3).ignoresSafeArea()
            Image(.loseFrame)
                .resizable()
                .scaledToFit()
                .frame(height: screenHeight*0.3)
            VStack {
                Image(.repeatButton)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight*0.085)
                    .onTapGesture {
                        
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
                        coordinator.navigate(to: .mainMenu)
                    }
            }
            .offset(y: screenHeight*0.035)
        }
        
        .onAppear {
            lifeManager.useLife()
            if sound {
                SoundManager.instance.playSound(sound: "failSound")
            }
        }
        
    }
}

#Preview {
    YouLose()
        .environmentObject(LifeManager())
}
