import Foundation
import SwiftUI
import Combine

class LifeManager: ObservableObject {
    @AppStorage("lifeCount") var lifeCount = 5
    @AppStorage("lastLifeTime") private var lastLifeTimeStamp: Double = 0
    
    @Published var timeUntilNextLife: Int = 0
    
    private var timer: Timer?
    private let lifeRegenerationTime: Int = 1500
    private let maxLives = 5
    
    init() {
        calculateTimeUntilNextLife()
        startTimer()
    }
    
    private func calculateTimeUntilNextLife() {
        guard lifeCount < maxLives else {
            timeUntilNextLife = 0
            return
        }
        
        let currentTime = Date().timeIntervalSince1970
        let timePassed = currentTime - lastLifeTimeStamp
        
        if timePassed >= Double(lifeRegenerationTime) {
            let livesToAdd = min(Int(timePassed) / lifeRegenerationTime, maxLives - lifeCount)
            lifeCount += livesToAdd
            lastLifeTimeStamp = currentTime
            
            if lifeCount < maxLives {
                timeUntilNextLife = lifeRegenerationTime
            } else {
                timeUntilNextLife = 0
            }
        } else {
            timeUntilNextLife = lifeRegenerationTime - Int(timePassed)
        }
    }
    
    private func startTimer() {
        timer?.invalidate()
        
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.updateTimer()
        }
    }
    
    private func updateTimer() {
        guard lifeCount < maxLives else {
            timeUntilNextLife = 0
            return
        }
        
        if timeUntilNextLife > 0 {
            timeUntilNextLife -= 1
        } else {
            addLife()
        }
    }
    
    private func addLife() {
        if lifeCount < maxLives {
            lifeCount += 1
            lastLifeTimeStamp = Date().timeIntervalSince1970
            
            if lifeCount < maxLives {
                timeUntilNextLife = lifeRegenerationTime
            } else {
                timeUntilNextLife = 0
            }
        }
    }
    
    func useLife() {
        if lifeCount > 0 {
            lifeCount -= 1
            if lifeCount < maxLives && timeUntilNextLife == 0 {
                lastLifeTimeStamp = Date().timeIntervalSince1970
                timeUntilNextLife = lifeRegenerationTime
                startTimer()
            }
        }
    }
    
    func formatTime(_ seconds: Int) -> String {
        let minutes = seconds / 60
        let remainingSeconds = seconds % 60
        return String(format: "%02d:%02d", minutes, remainingSeconds)
    }
    
    deinit {
        timer?.invalidate()
    }
}


struct ShopItem: Equatable {
    var name: String
    var cost: Int
}

class Arrays {
    
    static var shopInfo = [
       ShopItem(name: "shopItem_1", cost: 300),
       ShopItem(name: "shopItem_2", cost: 400),
       ShopItem(name: "shopItem_3", cost: 500)
    ]
    
    static var cardsLevel_1 = [
        "card1","card2","card3"
    ]
    static var cardsLevel_2 = [
        "card2","card3","card4"
    ]
    static var cardsLevel_3 = [
        "card3","card4","card5"
    ]
    static var cardsLevel_4 = [
        "card4","card5","card6"
    ]
    static var cardsLevel_5 = [
        "card5","card6","card7","card8"
    ]
    static var cardsLevel_6 = [
        "card6","card7","card8","card9"
    ]
    static var cardsLevel_7 = [
        "card7","card8","card9","card10"
    ]
    static var cardsLevel_8 = [
        "card1","card2","card3","card4"
    ]
    static var cardsLevel_9 = [
        "card2","card4","card6","card8"
    ]
    static var cardsLevel_10 = [
        "card3","card5","card7","card9","card10"
    ]
    static var cardsLevel_11 = [
        "card3","card4","card5","card6","card10"
    ]
    static var cardsLevel_12 = [
        "card5","card7","card8","card9","card10"
    ]
    static var cardsLevel_13 = [
        "card1","card5","card7","card9","card10"
    ]
    static var cardsLevel_14 = [
        "card1","card2","card4","card5","card10"
    ]
    static var cardsLevel_15 = [
        "card3","card5","card7","card8","card9","card10"
    ]
    static var cardsLevel_16 = [
        "card1","card2","card3","card4","card5","card10"
    ]
    static var cardsLevel_17 = [
        "card3","card4","card5","card8","card9","card10"
    ]
    static var cardsLevel_18 = [
        "card2","card5","card6","card8","card9","card10"
    ]
    static var cardsLevel_19 = [
        "card1","card5","card7","card8","card9","card10"
    ]
    static var cardsLevel_20 = [
        "card2","card3","card5","card6","card9","card10"
    ]
}
