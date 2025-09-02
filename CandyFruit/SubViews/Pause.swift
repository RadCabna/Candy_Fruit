

import SwiftUI

struct Pause: View {
    @EnvironmentObject var coordinator: Coordinator
    @AppStorage("sound") var sound = false
    @AppStorage("vibrations") var vibrations = false
    @Binding var showPause: Bool
    var body: some View {
        ZStack {
            Color.black.opacity(0.3).ignoresSafeArea()
            Image(.pauseFrame)
                .resizable()
                .scaledToFit()
                .frame(height: screenHeight*0.5)
            VStack {
                Image(.continueButton)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight*0.085)
                    .onTapGesture {
                        showPause.toggle()
                    }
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
                Image(.exitButton)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight*0.085)
                    .onTapGesture {
                        coordinator.navigate(to: .mainMenu)
                    }
                HStack {
                    ZStack {
                        Image(sound ? .settingButtonOn : .settingButtonOff)
                            .resizable()
                            .scaledToFit()
                            .frame(height: screenHeight*0.085)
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
                            .frame(height: screenHeight*0.085)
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
            .offset(y: screenHeight*0.035)
        }
        
        .onChange(of: sound) { _ in
            if !sound {
                SoundManager.instance.stopAllSounds()
            }
        }
        
        
    }
}

#Preview {
    Pause(showPause: .constant(true))
}
