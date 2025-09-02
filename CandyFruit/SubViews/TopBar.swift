

import SwiftUI

struct TopBar: View {
    @AppStorage("coinCount") var coinCount: Int = 0
    @ObservedObject var lifeManager: LifeManager
    
    var body: some View {
        ZStack {
            Image("gameTopFrame")
                .resizable()
                .scaledToFit()
                .frame(height: screenHeight * 0.1)
            HStack {
                ZStack {
                    Image(.coinFrame)
                        .resizable()
                        .scaledToFit()
                        .frame(height: screenHeight*0.047)
                        .overlay{
                            Text("\(coinCount)")
                                .font(Font.custom("Gotham", size: screenHeight*0.03))
                                .fontWeight(.bold)
                                .foregroundStyle(Color.white)
                                .frame(maxWidth: .infinity, alignment: .trailing)
                                .padding(.trailing, screenHeight*0.01)
                        }
                }
                Spacer()
                Image(.lifeFrame)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight*0.07)
                    .overlay(
                        ZStack {
                            Text("\(lifeManager.lifeCount)")
                                .font(Font.custom("Gotham", size: screenHeight*0.03))
                                .fontWeight(.bold)
                                .foregroundStyle(Color.white)
                                .offset(x: screenHeight*0.02, y: -screenHeight*0.012)
                            Text(lifeManager.formatTime(lifeManager.timeUntilNextLife))
                                .font(Font.custom("Gotham", size: screenHeight*0.015))
                                .fontWeight(.bold)
                                .foregroundStyle(Color.white)
                                .offset(x: screenHeight*0.005, y: screenHeight*0.023)
                        }
                    )
            }
            .frame(maxWidth: screenHeight*0.37)
        }
        .frame(maxHeight: .infinity, alignment: .top)
        .padding(.top, screenHeight*0.08)
    }
    
}

#Preview {
    TopBar(lifeManager: LifeManager())
}
