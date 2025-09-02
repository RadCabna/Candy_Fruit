

import SwiftUI

struct NoCoins: View {
    @Binding var showNoCoins: Bool
    var body: some View {
        ZStack {
            Image(.noCoinsFrame)
                .resizable()
                .scaledToFit()
                .frame(height: screenHeight*0.4)
            Image(.okayButton)
                .resizable()
                .scaledToFit()
                .frame(height: screenHeight*0.085)
                .offset(y: screenHeight*0.125)
                .onTapGesture {
                    showNoCoins.toggle()
                }
        }
    }
}

#Preview {
    NoCoins(showNoCoins: .constant(true))
}
