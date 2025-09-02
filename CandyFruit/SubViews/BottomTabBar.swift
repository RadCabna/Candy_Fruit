//
//  BottomTabBar.swift
//  CandyFruit
//
//  Created by Алкександр Степанов on 29.08.2025.
//

import SwiftUI

struct BottomTabBar: View {
    @EnvironmentObject var coordinator: Coordinator
    @AppStorage("menuChange") var menuChange = false
    @State private var iconScale: [CGFloat] = [1, 1, 1]
    @State private var iconOffset: [CGFloat] = [0, 0, 0]
    @Binding var menuSelected: Int
    var body: some View {
        ZStack {
            Image(.bottomBarFrame)
                .resizable()
                .scaledToFit()
                .frame(height: screenHeight*0.174)
                .overlay(
                    HStack(spacing: screenHeight*0.05) {
                        Image(.shopIcon)
                            .resizable()
                            .scaledToFit()
                            .frame(height: screenHeight*0.09)
                            .scaleEffect(x: iconScale[0], y: iconScale[0])
                            .offset(y: -screenHeight*iconOffset[0])
                            .onTapGesture {
                                if menuSelected != 0 {
                                    menuChange.toggle()
                                    animateIconHide(menuIndex: menuSelected)
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                        coordinator.navigate(to: .shop)
                                    }
                                }
                            }
                        Image(.menuIcon)
                            .resizable()
                            .scaledToFit()
                            .frame(height: screenHeight*0.09)
                            .scaleEffect(x: iconScale[1], y: iconScale[1])
                            .offset(y: -screenHeight*iconOffset[1])
                            .onTapGesture {
                                if menuSelected != 1 {
                                    menuChange.toggle()
                                    animateIconHide(menuIndex: menuSelected)
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                        coordinator.navigate(to: .mainMenu)
                                    }
                                }
                            }
                        Image(.settingsIcon)
                            .resizable()
                            .scaledToFit()
                            .frame(height: screenHeight*0.09)
                            .scaleEffect(x: iconScale[2], y: iconScale[2])
                            .offset(y: -screenHeight*iconOffset[2])
                            .onTapGesture {
                                if menuSelected != 2 {
                                    menuChange.toggle()
                                    animateIconHide(menuIndex: menuSelected)
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                        coordinator.navigate(to: .settings)
                                    }
                                }
                            }
                    }
                )
        }
        .frame(maxHeight: .infinity, alignment: .bottom)
        .ignoresSafeArea()
        
        .onAppear {
            animateIcon(menuIndex: menuSelected)
        }
    }
    
    func animateIcon(menuIndex: Int) {
        withAnimation(Animation.easeInOut(duration: 0.3)) {
            iconOffset[menuIndex] = 0.005
            iconScale[menuIndex] = 1.15
        }
    }
    
    func animateIconHide(menuIndex: Int) {
        withAnimation(Animation.easeInOut(duration: 0.3)) {
            iconOffset[menuIndex] = 0
            iconScale[menuIndex] = 1
        }
    }
    
}

#Preview {
    BottomTabBar(menuSelected: .constant(0))
}
