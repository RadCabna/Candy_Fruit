

import SwiftUI

struct NoLife: View {
    @ObservedObject var lifeManager: LifeManager
    @Binding var showNoLife: Bool
    
    var body: some View {
        ZStack {
            Image(.noLifeFrame)
                .resizable()
                .scaledToFit()
                .frame(height: screenHeight*0.4)
            Image(.waitButton)
                .resizable()
                .scaledToFit()
                .frame(height: screenHeight*0.085)
                .offset(y: screenHeight*0.06)
                .onTapGesture {
                    showNoLife.toggle()
                }
            Text("\(lifeManager.lifeCount)")
                .font(Font.custom("Gotham", size: screenHeight*0.05))
                .fontWeight(.bold)
                .foregroundStyle(Color.white)
                .offset(y: -screenHeight*0.115)
            Text(lifeManager.formatTime(lifeManager.timeUntilNextLife))
                .font(Font.custom("Gotham", size: screenHeight*0.033))
                .fontWeight(.bold)
                .foregroundStyle(Color.white)
                .offset(y: screenHeight*0.125)
        }
    }
}

#Preview {
    NoLife(lifeManager: LifeManager(), showNoLife: .constant(true))
}
