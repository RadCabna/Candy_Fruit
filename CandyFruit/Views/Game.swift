import SwiftUI
import SpriteKit

struct Game: View {
    @AppStorage("sound") var sound = false
    @AppStorage("vibrations") var vibrations = false
    @EnvironmentObject var coordinator: Coordinator
    @AppStorage("levelNumber") var levelNumber = 1
    @AppStorage("coinCount") var coinCount: Int = 0
    @State private var gameScene: GameScene?
    @State private var score = 0
    @State private var isGamePaused = false
    @State private var finishedCards: [String] = []
    @State private var cardNames = Arrays.cardsLevel_1
    @State private var boostPresented = false
    @State private var pausePresented = false
    @State private var youWin = false
    @State private var youLose = false
    @State private var blackOpacity: CGFloat = 0
    var body: some View {
        ZStack {
            GeometryReader { geometry in
                let scene = GameScene(score: $score, isGamePaused: $isGamePaused, finishedCards: $finishedCards, cardNames: $cardNames)
                
                SpriteView(scene: scene)
                    .frame(width: geometry.size.width, height: geometry.size.height)
                    .onAppear {
                        gameScene = scene
                    }
            }
            .ignoresSafeArea()
            
            VStack {
                ZStack {
                    Image("gameTopFrame")
                        .resizable()
                        .scaledToFit()
                        .frame(height: screenHeight * 0.1)
                    HStack {
                        Image(.pauseButton)
                            .resizable()
                            .scaledToFit()
                            .frame(height: screenHeight*0.045)
                            .onTapGesture {
                                pausePresented.toggle()
                            }
                        VStack(spacing: -screenHeight*0.007) {
                            Text("\(levelNumber)")
                                .font(Font.custom("Gotham", size: screenHeight*0.03))
                                .fontWeight(.bold)
                                .foregroundStyle(Color.white)
                            Text("level")
                                .font(Font.custom("Gotham", size: screenHeight*0.014))
                                .fontWeight(.medium)
                                .foregroundStyle(Color.white)
                        }
                        Spacer()
                        ZStack {
                            Image(.coinFrame)
                                .resizable()
                                .scaledToFit()
                                .frame(height: screenHeight*0.04)
                            Text("\(coinCount)")
                                .font(Font.custom("Gotham", size: screenHeight*0.03))
                                .fontWeight(.bold)
                                .foregroundStyle(Color.white)
                                .frame(maxWidth: .infinity, alignment: .trailing)
                                .padding(.trailing, screenHeight*0.05)
                        }
                    }
                    .frame(maxWidth: screenHeight*0.37)
                }
                .padding(.top, screenHeight*0.08)
                Image(.boostButton)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight*0.1)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, screenHeight*0.024)
                    .onTapGesture {
                        boostPresented.toggle()
                    }
                Spacer()
                
                BottomCardsView(finishedCards: finishedCards)
                
            }
            
            Color.black.opacity(blackOpacity)
            
            if pausePresented {
                Pause(showPause: $pausePresented)
            }
            if boostPresented {
                Boost(boostPresented: $boostPresented)
            }
            if youWin {
                YouWin()
            }
            if youLose {
                YouLose()
            }
        }
        .ignoresSafeArea()
        
        .onChange(of: finishedCards) { _ in
            if finishedCards.count == cardNames.count {
                if finishedCards == cardNames {
                    youWin = true
                } else {
                    youLose = true
                }
            }
        }
        
        .onAppear {
            updateLevels()
        }
        
        .onChange(of: youWin) { _ in
            if youWin {
                showSubView()
            } else {
                hideSubView()
            }
        }
        
        .onChange(of: youLose) { _ in
            if youLose {
                showSubView()
            } else {
                hideSubView()
            }
        }
        
        .onChange(of: boostPresented) { _ in
            if boostPresented {
                showSubView()
            } else {
                hideSubView()
            }
        }
        
        .onChange(of: pausePresented) { _ in
            if pausePresented {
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
    
    func updateLevels() {
        switch levelNumber {
        case 1:
            cardNames = Arrays.cardsLevel_1
        case 2:
            cardNames = Arrays.cardsLevel_2
        case 3:
            cardNames = Arrays.cardsLevel_3
        case 4:
            cardNames = Arrays.cardsLevel_4
        case 5:
            cardNames = Arrays.cardsLevel_5
        case 6:
            cardNames = Arrays.cardsLevel_6
        case 7:
            cardNames = Arrays.cardsLevel_7
        case 8:
            cardNames = Arrays.cardsLevel_8
        case 9:
            cardNames = Arrays.cardsLevel_9
        case 10:
            cardNames = Arrays.cardsLevel_10
        case 11:
            cardNames = Arrays.cardsLevel_11
        case 12:
            cardNames = Arrays.cardsLevel_12
        case 13:
            cardNames = Arrays.cardsLevel_13
        case 14:
            cardNames = Arrays.cardsLevel_14
        case 15:
            cardNames = Arrays.cardsLevel_15
        case 16:
            cardNames = Arrays.cardsLevel_16
        case 17:
            cardNames = Arrays.cardsLevel_17
        case 18:
            cardNames = Arrays.cardsLevel_18
        case 19:
            cardNames = Arrays.cardsLevel_19
        case 20:
            cardNames = Arrays.cardsLevel_20
        default:
            cardNames = Arrays.cardsLevel_1
        }
    }
    
}

#Preview {
    Game()
        .environmentObject(Coordinator())
        .environmentObject(LifeManager())
}

struct BottomCardsView: View {
    @AppStorage("levelNumber") var levelNumber = 1
    let finishedCards: [String]
    let cardNames = ["card1", "card2", "card3", "card4", "card5"]
    
    var body: some View {
        ZStack {
            Image("bottomFrame")
                .resizable()
                .scaledToFit()
                .frame(height: screenHeight * 0.35)
                .overlay(
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: screenHeight*0.01), count: 3), spacing: screenHeight*0.01) {
                        ForEach(0..<6, id: \.self) { index in
                            ZStack {
                                // Рамка для карты
                                Image("cardFrame")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: screenHeight * 0.15)
                                
                                
                                if index < finishedCards.count {
                                    let cardName = finishedCards[index]
                                    
                                    Image(cardName)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(height: screenHeight * 0.12)
                                        .transition(.scale.combined(with: .opacity))
                                }
                                if levelNumber < 15 && index == 5 {
                                    VStack {
                                        Image(.lock)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: screenHeight*0.06)
                                        Text("15+")
                                            .font(Font.custom("Gotham", size: screenHeight*0.02))
                                            .fontWeight(.medium)
                                            .foregroundStyle(Color.white)
                                        Text("level")
                                            .font(Font.custom("Gotham", size: screenHeight*0.014))
                                            .fontWeight(.medium)
                                            .foregroundStyle(Color.white)
                                    }
                                }
                                if levelNumber < 10 && index == 4 {
                                    VStack {
                                        Image(.lock)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: screenHeight*0.06)
                                        Text("10+")
                                            .font(Font.custom("Gotham", size: screenHeight*0.02))
                                            .fontWeight(.medium)
                                            .foregroundStyle(Color.white)
                                        Text("level")
                                            .font(Font.custom("Gotham", size: screenHeight*0.014))
                                            .fontWeight(.medium)
                                            .foregroundStyle(Color.white)
                                    }
                                }
                                if levelNumber < 5 && index == 3 {
                                    VStack {
                                        Image(.lock)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: screenHeight*0.06)
                                        Text("5+")
                                            .font(Font.custom("Gotham", size: screenHeight*0.02))
                                            .fontWeight(.medium)
                                            .foregroundStyle(Color.white)
                                        Text("level")
                                            .font(Font.custom("Gotham", size: screenHeight*0.014))
                                            .fontWeight(.medium)
                                            .foregroundStyle(Color.white)
                                    }
                                }
                            }
                        }
                    }
                        .frame(maxWidth: screenHeight*0.35)
                        .padding(.bottom, screenHeight*0.015)
                    
                )
        }
        .animation(.easeInOut(duration: 0.3), value: finishedCards.count)
    }
    
}

class GameScene: SKScene, SKPhysicsContactDelegate {
    @AppStorage("sound") var sound = false
    @AppStorage("vibrations") var vibrations = false
    var screenWidth = UIScreen.main.bounds.width
    var screenHeight = UIScreen.main.bounds.height
    
    var pins: [SKSpriteNode] = []
    var pinStates: [Bool] = []
    
    var cards: [SKSpriteNode] = []
    
    @Binding var cardNames: [String]
    @Binding var score: Int
    @Binding var isGamePaused: Bool
    @Binding var finishedCards: [String]
    
    let pinCategory: UInt32 = 8
    let cardCategory: UInt32 = 16
    let wallCategory: UInt32 = 2
    let floorCategory: UInt32 = 4
    let finishLineCategory: UInt32 = 32
    
    init(score: Binding<Int>, isGamePaused: Binding<Bool>, finishedCards: Binding<[String]>, cardNames: Binding<[String]>) {
        self._score = score
        self._isGamePaused = isGamePaused
        self._finishedCards = finishedCards
        self._cardNames = cardNames
        super.init(size: UIScreen.main.bounds.size)
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func didMove(to view: SKView) {
        physicsWorld.contactDelegate = self
        physicsWorld.gravity = CGVector(dx: 0, dy: -3.0)
        
        setupBackground()
        createWalls()
        createFloor()
        createFinishLine()
        createPins()
        createAllCards()
    }
    
    func setupBackground() {
        let backgroundImage = SKSpriteNode(imageNamed: "backGround1")
        backgroundImage.size = self.size
        backgroundImage.position = CGPoint(x: self.size.width / 2, y: self.size.height / 2)
        backgroundImage.zPosition = -1
        addChild(backgroundImage)
    }
    
    func createWalls() {
        let leftWall = SKShapeNode(rectOf: CGSize(width: 10, height: screenHeight))
        leftWall.position = CGPoint(x: 0, y: screenHeight * 0.5)
        leftWall.fillColor = .clear
        leftWall.strokeColor = .clear
        leftWall.physicsBody = SKPhysicsBody(rectangleOf: CGSize(width: 10, height: screenHeight))
        leftWall.physicsBody?.isDynamic = false
        leftWall.physicsBody?.categoryBitMask = wallCategory
        leftWall.physicsBody?.collisionBitMask = cardCategory
        leftWall.physicsBody?.restitution = 0.2
        addChild(leftWall)
        
        let rightWall = SKShapeNode(rectOf: CGSize(width: 10, height: screenHeight))
        rightWall.position = CGPoint(x: screenWidth, y: screenHeight * 0.5)
        rightWall.fillColor = .clear
        rightWall.strokeColor = .clear
        rightWall.physicsBody = SKPhysicsBody(rectangleOf: CGSize(width: 10, height: screenHeight))
        rightWall.physicsBody?.isDynamic = false
        rightWall.physicsBody?.categoryBitMask = wallCategory
        rightWall.physicsBody?.collisionBitMask = cardCategory
        rightWall.physicsBody?.restitution = 0.2
        addChild(rightWall)
        
        let topWall = SKShapeNode(rectOf: CGSize(width: screenWidth, height: 10))
        topWall.position = CGPoint(x: screenWidth * 0.5, y: screenHeight)
        topWall.fillColor = .clear
        topWall.strokeColor = .clear
        topWall.physicsBody = SKPhysicsBody(rectangleOf: CGSize(width: screenWidth, height: 10))
        topWall.physicsBody?.isDynamic = false
        topWall.physicsBody?.categoryBitMask = wallCategory
        topWall.physicsBody?.collisionBitMask = cardCategory
        topWall.physicsBody?.restitution = 0.2
        addChild(topWall)
    }
    
    func createFloor() {
        let floor = SKShapeNode(rectOf: CGSize(width: screenWidth, height: 1))
        floor.position = CGPoint(x: screenWidth * 0.5, y: 0)
        floor.fillColor = .clear
        floor.strokeColor = .clear
        floor.physicsBody = SKPhysicsBody(rectangleOf: CGSize(width: screenWidth, height: 1))
        floor.physicsBody?.isDynamic = false
        floor.physicsBody?.categoryBitMask = floorCategory
        floor.physicsBody?.contactTestBitMask = cardCategory
        addChild(floor)
    }
    
    func createFinishLine() {
        let finishLine = SKShapeNode(rectOf: CGSize(width: screenWidth, height: 5))
        finishLine.position = CGPoint(x: screenWidth * 0.5, y: screenHeight * 0.2)
        finishLine.fillColor = .clear
        finishLine.strokeColor = .clear
        finishLine.physicsBody = SKPhysicsBody(rectangleOf: CGSize(width: screenWidth, height: 5))
        finishLine.physicsBody?.isDynamic = false
        finishLine.physicsBody?.categoryBitMask = finishLineCategory
        finishLine.physicsBody?.contactTestBitMask = cardCategory
        finishLine.physicsBody?.collisionBitMask = 0
        finishLine.name = "finishLine"
        addChild(finishLine)
    }
    
    func createPins() {
        
        let pinPositions: [CGPoint] = [
            CGPoint(x: screenWidth * 0.2, y: screenHeight * 0.65),
            CGPoint(x: screenWidth * 0.5, y: screenHeight * 0.7),
            CGPoint(x: screenWidth * 0.8, y: screenHeight * 0.65),
            CGPoint(x: screenWidth * 0.35, y: screenHeight * 0.57),
            CGPoint(x: screenWidth * 0.65, y: screenHeight * 0.57),
            CGPoint(x: screenWidth * 0.23, y: screenHeight * 0.5),
            CGPoint(x: screenWidth * 0.5, y: screenHeight * 0.48),
            CGPoint(x: screenWidth * 0.77, y: screenHeight * 0.5),
            CGPoint(x: screenWidth * 0.38, y: screenHeight * 0.4),
            CGPoint(x: screenWidth * 0.62, y: screenHeight * 0.4),
            CGPoint(x: screenWidth * 0.14, y: screenHeight * 0.4),
            CGPoint(x: screenWidth * 0.85, y: screenHeight * 0.4),
        ]
        
        for i in 0..<pinPositions.count {
            let pin = SKSpriteNode(imageNamed: "pinOn")
            pin.size = CGSize(width: screenWidth * 0.08, height: screenWidth * 0.08)
            
            pin.position = pinPositions[i]
            
            pin.physicsBody = SKPhysicsBody(circleOfRadius: pin.size.width / 2)
            pin.physicsBody?.isDynamic = false
            pin.physicsBody?.categoryBitMask = pinCategory
            pin.physicsBody?.contactTestBitMask = 0
            pin.physicsBody?.collisionBitMask = cardCategory
            pin.physicsBody?.restitution = 0.0
            pin.physicsBody?.friction = 0.0
            
            pin.name = "pin_\(i)"
            pin.zPosition = 1
            
            addChild(pin)
            pins.append(pin)
            pinStates.append(true)
        }
    }
    
    func createAllCards() {
        for i in 0..<cardNames.count {
            let card = SKSpriteNode(imageNamed: cardNames[i])
            card.size = CGSize(width: screenWidth * 0.15, height: screenWidth * 0.2)
            
            var randomX: CGFloat
            var randomY: CGFloat
            var validPosition = false
            var attempts = 0
            
            repeat {
                randomX = CGFloat.random(in: card.size.width...screenWidth - card.size.width)
                randomY = CGFloat.random(in: screenHeight * 0.6...screenHeight * 0.9)
                
                validPosition = true
                
                for pin in pins {
                    let distance = sqrt(pow(randomX - pin.position.x, 2) + pow(randomY - pin.position.y, 2))
                    if distance < screenWidth * 0.12 {
                        validPosition = false
                        break
                    }
                }
                
                for existingCard in cards {
                    let distance = sqrt(pow(randomX - existingCard.position.x, 2) + pow(randomY - existingCard.position.y, 2))
                    if distance < screenWidth * 0.15 {
                        validPosition = false
                        break
                    }
                }
                
                attempts += 1
            } while !validPosition && attempts < 100
            
            card.position = CGPoint(x: randomX, y: randomY)
            
            card.physicsBody = SKPhysicsBody(rectangleOf: card.size)
            card.physicsBody?.isDynamic = true
            card.physicsBody?.categoryBitMask = cardCategory
            card.physicsBody?.contactTestBitMask = floorCategory | finishLineCategory
            card.physicsBody?.collisionBitMask = pinCategory | wallCategory | cardCategory
            card.physicsBody?.restitution = 0.1
            card.physicsBody?.friction = 0.1
            card.physicsBody?.mass = 0.8
            card.physicsBody?.linearDamping = 0.2
            card.physicsBody?.allowsRotation = true
            
            card.name = cardNames[i]
            card.zPosition = 3
            
            addChild(card)
            cards.append(card)
        }
    }
    
    func togglePin(at index: Int) {
        guard index < pins.count else { return }
        
        pinStates[index].toggle()
        if sound {
            SoundManager.instance.playSound(sound: "tapSound")
        }
        let pin = pins[index]
        
        if pinStates[index] {
            pin.texture = SKTexture(imageNamed: "pinOn")
            pin.physicsBody?.collisionBitMask = cardCategory
            pin.physicsBody?.contactTestBitMask = 0
            pin.physicsBody?.categoryBitMask = pinCategory
        } else {
            pin.texture = SKTexture(imageNamed: "pinOff")
            pin.physicsBody?.collisionBitMask = 0
            pin.physicsBody?.contactTestBitMask = 0
            pin.physicsBody?.categoryBitMask = 0
            
            for card in cards {
                let distance = sqrt(pow(card.position.x - pin.position.x, 2) + pow(card.position.y - pin.position.y, 2))
                if distance < screenWidth * 0.15 {
                    card.physicsBody?.velocity = CGVector(dx: 0, dy: 0)
                    card.physicsBody?.angularVelocity = 0
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                        card.physicsBody?.applyImpulse(CGVector(dx: 0, dy: -30))
                    }
                }
            }
        }
    }
    
    func togglePause() {
        if isGamePaused {
            physicsWorld.speed = 0
        } else {
            physicsWorld.speed = 1
        }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        
        guard !isGamePaused else { return }
        
        if let touch = touches.first {
            let touchLocation = touch.location(in: self)
            
            for (index, pin) in pins.enumerated() {
                if pin.contains(touchLocation) {
                    togglePin(at: index)
                    return
                }
            }
        }
    }
    
    func didBegin(_ contact: SKPhysicsContact) {
        let bodies = [contact.bodyA, contact.bodyB]
        
        if bodies.contains(where: { $0.categoryBitMask == cardCategory }) &&
            bodies.contains(where: { $0.categoryBitMask == finishLineCategory }) {
            
            if let cardBody = bodies.first(where: { $0.categoryBitMask == cardCategory }),
               let cardNode = cardBody.node as? SKSpriteNode,
               let cardName = cardNode.name {
                
                if !finishedCards.contains(cardName) {
                    finishedCards.append(cardName)
                    
                    if sound {
                        SoundManager.instance.playSound(sound: "lineSound")
                    }
                    if vibrations {
                        generateImpactFeedback(style: .heavy)
                    }
                }
            }
        }
        
        if bodies.contains(where: { $0.categoryBitMask == cardCategory }) &&
            bodies.contains(where: { $0.categoryBitMask == floorCategory }) {
            
            if let cardBody = bodies.first(where: { $0.categoryBitMask == cardCategory }),
               let cardNode = cardBody.node as? SKSpriteNode {
                
                cardNode.physicsBody?.applyImpulse(CGVector(dx: 0, dy: 30))
            }
        }
    }
    
    func generateImpactFeedback(style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let generator = UIImpactFeedbackGenerator(style: style)
        if vibrations {
            generator.prepare()
            generator.impactOccurred()
        }
    }
}
