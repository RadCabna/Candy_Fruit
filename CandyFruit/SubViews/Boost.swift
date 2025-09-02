//
//  Boost.swift
//  CandyFruit
//
//  Created by Алкександр Степанов on 29.08.2025.
//

import SwiftUI

struct Boost: View {
    @Binding var boostPresented: Bool
    @AppStorage("coinCount") var coinCount: Int = 0
    @State private var shopData = UserDefaults.standard.array(forKey: "shopData") as? [Int] ?? [0,0,0]
    @State private var shopInfo = Arrays.shopInfo
    @State private var blackOpacity: CGFloat = 0
    @State private var showNoCoins = false
    var body: some View {
        ZStack {
            VStack {
                Image(.boostFrame)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight*0.5)
                    .overlay(
                        VStack {
                            HStack {
                                ZStack {
                                    Image(.boost1)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(height: screenHeight*0.16)
                                    Text("300")
                                        .font(Font.custom("Gotham", size: screenHeight*0.02))
                                        .fontWeight(.bold)
                                        .foregroundStyle(Color.white)
                                        .offset(x: screenHeight*0.01 ,y: screenHeight*0.053)
                                    Text("\(shopData[0])")
                                        .font(Font.custom("Gotham", size: screenHeight*0.02))
                                        .fontWeight(.bold)
                                        .foregroundStyle(Color.white)
                                        .offset(x: screenHeight*0.058 ,y: -screenHeight*0.06)
                                }
                                .onTapGesture {
                                    useBoost(item: 0)
                                }
                                ZStack {
                                    Image(.boost2)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(height: screenHeight*0.16)
                                    Text("400")
                                        .font(Font.custom("Gotham", size: screenHeight*0.02))
                                        .fontWeight(.bold)
                                        .foregroundStyle(Color.white)
                                        .offset(x: screenHeight*0.01 ,y: screenHeight*0.053)
                                    Text("\(shopData[1])")
                                        .font(Font.custom("Gotham", size: screenHeight*0.02))
                                        .fontWeight(.bold)
                                        .foregroundStyle(Color.white)
                                        .offset(x: screenHeight*0.058 ,y: -screenHeight*0.06)
                                }
                                .onTapGesture {
                                    useBoost(item: 1)
                                }
                            }
                            ZStack {
                                Image(.boost3)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: screenHeight*0.16)
                                Text("500")
                                    .font(Font.custom("Gotham", size: screenHeight*0.02))
                                    .fontWeight(.bold)
                                    .foregroundStyle(Color.white)
                                    .offset(x: screenHeight*0.01 ,y: screenHeight*0.053)
                                Text("\(shopData[2])")
                                    .font(Font.custom("Gotham", size: screenHeight*0.02))
                                    .fontWeight(.bold)
                                    .foregroundStyle(Color.white)
                                    .offset(x: screenHeight*0.058 ,y: -screenHeight*0.06)
                            }
                            .onTapGesture {
                                useBoost(item: 2)
                            }
                        }
                            .offset(y: screenHeight*0.04)
                    )
                Image(.backButton)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight*0.085)
                    .onTapGesture {
                        boostPresented.toggle()
                    }
            }
            Color.black.opacity(blackOpacity).ignoresSafeArea()
            
            if showNoCoins {
                NoCoins(showNoCoins: $showNoCoins)
            }
            
        }
        
        .onChange(of: showNoCoins) { _ in
            if showNoCoins {
                showSubView()
            } else {
                hideSubView()
            }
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
    
    func useBoost(item: Int) {
        if shopData[item] == 1 {
            boostPresented.toggle()
            shopData[item] = 0
            UserDefaults.standard.set(shopData, forKey: "shopData")
        } else if shopData[item] != 1 && coinCount >= shopInfo[item].cost {
            coinCount -= shopInfo[item].cost
            boostPresented.toggle()
            shopData[item] = 0
            UserDefaults.standard.set(shopData, forKey: "shopData")
        } else {
            showNoCoins = true
        }
    }
    
}

#Preview {
    Boost(boostPresented: .constant(true))
}
