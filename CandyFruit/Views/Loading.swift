

import SwiftUI

struct Loading: View {
    @EnvironmentObject var coordinator: Coordinator
    @AppStorage("levelInfo") var level = false
    @State private var shadowRadius: Double = 3
    var body: some View {
        GeometryReader { geometry in
            let height = geometry.size.height
            let width = geometry.size.width
            let isLandscape = width > height
            if isLandscape {
                ZStack {
                    Backgrounds(backgroundNumber: 1)
                    Image(.gameLogo)
                        .resizable()
                        .scaledToFit()
                        .frame(height: width*0.35)
                    Text("Loading...")
                        .font(Font.custom("Gotham", size: width*0.04))
                        .fontWeight(.bold)
                        .foregroundStyle(Color.text)
                        .offset(y: height*0.4)
                }
                .ignoresSafeArea()
                .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
            } else {
                ZStack {
                    Backgrounds(backgroundNumber: 1)
                    Image(.gameLogo)
                        .resizable()
                        .scaledToFit()
                        .frame(height: height*0.35)
                        .shadow(color: Color.text, radius: shadowRadius)
                    Text("Loading...")
                        .font(Font.custom("Gotham", size: screenHeight*0.04))
                        .fontWeight(.bold)
                        .foregroundStyle(Color.text)
                        .offset(y: height*0.4)
                }
                .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
            }
        }
        
        .onChange(of: level) { _ in
            if level {
                DispatchQueue.main.asyncAfter(deadline: .now()) {
                    coordinator.navigate(to: .mainMenu)
                }
            }
        }
        
        .onAppear {
            shadowAnimation()
            DispatchQueue.main.asyncAfter(deadline: .now() + 4) {
                //                coordinator.navigate(to: .mainMenu)
            }
        }
        
    }
    
    func shadowAnimation() {
        withAnimation(Animation.easeInOut(duration: 1).repeatForever(autoreverses: true)) {
            shadowRadius = 10
        }
    }
    
}

#Preview {
    Loading()
}
