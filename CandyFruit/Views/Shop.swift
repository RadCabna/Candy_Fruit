

import SwiftUI

struct Shop: View {
    @EnvironmentObject var lifeManager: LifeManager
    @AppStorage("coinCount") var coinCount: Int = 0
    @AppStorage("menuChange") var menuChange = false
    @State private var frameOffset: CGFloat = 0.6
    @State private var shopData = UserDefaults.standard.array(forKey: "shopData") as? [Int] ?? [0,0,0]
    @State private var shopInfo = Arrays.shopInfo
    @State private var blackOpacity: CGFloat = 0
    @State private var showNoCoins = false
    
    var body: some View {
        ZStack {
            
            Backgrounds(backgroundNumber: 2)
            
            ZStack {
                Image(.shopFrame)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight*0.6)
                VStack {
                    ForEach(0..<shopInfo.count, id: \.self) { item in
                        ZStack {
                            Image(shopInfo[item].name)
                                .resizable()
                                .scaledToFit()
                                .frame(height: screenHeight*0.14)
                            Image(coinCount >= shopInfo[item].cost ? .onShopButton : .offShopButton)
                                .resizable()
                                .scaledToFit()
                                .frame(height: screenHeight*0.044)
                                .overlay(
                                    Text("buy for \(shopInfo[item].cost)")
                                        .font(Font.custom("Gotham", size: screenHeight*0.03))
                                        .fontWeight(.bold)
                                        .foregroundStyle(Color.white)
                                )
                                .offset(x: screenHeight*0.055, y: screenHeight*0.025)
                        }
                        .onTapGesture {
                            buyItem(item: item)
                        }
                    }
                }
                .offset(y: screenHeight*0.025)
            }
            .offset(y: screenHeight*0.06 + screenHeight*frameOffset)
            
            TopBar(lifeManager: lifeManager)
            
            BottomTabBar(menuSelected: .constant(0))
            
            Color.black.opacity(blackOpacity)
            
            if showNoCoins {
                NoCoins(showNoCoins: $showNoCoins)
            }
        }
        .ignoresSafeArea()
        
        .onChange(of: showNoCoins) { _ in
            if showNoCoins {
                showSubView()
            } else {
                hideSubView()
            }
        }
        
        .onChange(of: menuChange) { _ in
            hideShop()
        }
        
        .onAppear {
            showShop()
        }
        
    }
    
    func buyItem(item: Int) {
        if shopData[item] == 0 && coinCount >= shopInfo[item].cost {
            shopData[item] = 1
            coinCount -= shopInfo[item].cost
            UserDefaults.standard.set(shopData, forKey: "shopData")
        } else if coinCount < shopInfo[item].cost {
            showNoCoins = true
        }
    }
    
    func showSubView() {
        withAnimation(Animation.easeInOut(duration: 0.3)) {
            blackOpacity = 0.3
        }
    }
    
    func hideSubView() {
        withAnimation(Animation.easeInOut(duration: 0.3)) {
            blackOpacity = 0
        }
    }
    
    func showShop() {
        withAnimation(Animation.easeInOut(duration: 0.3)) {
            frameOffset = 0
        }
    }
    
    func hideShop() {
        withAnimation(Animation.easeInOut(duration: 0.3)) {
            frameOffset = 0.6
        }
    }
    
}

#Preview {
    Shop()
        .environmentObject(LifeManager())
}
