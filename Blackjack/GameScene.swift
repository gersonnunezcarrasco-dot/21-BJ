import SpriteKit

class GameScene: SKScene {
    private let blackjackLogic = Blackjack()
    private var gameHUD: GameHUD!
    private var isGameActive = true

    override func didMove(to view: SKView) {
        backgroundColor = UIColor(red: 0.0, green: 0.4, blue: 0.15, alpha: 1.0)
        gameHUD = GameHUD(sceneSize: self.size)
        gameHUD.zPosition = 100
        addChild(gameHUD)
        startNewGame()
    }

    func startNewGame() {
        isGameActive = true
        blackjackLogic.startGame()
        refreshTable()
        gameHUD.setStatusMessage(message: "TU TURNO")
    }

    private func refreshTable() {
        children.filter { $0 is CardNode }.forEach { $0.removeFromParent() }
        
        drawHand(hand: blackjackLogic.playerB.hand, positionY: size.height * 0.65, isDealer: true)
        drawHand(hand: blackjackLogic.playerA.hand, positionY: size.height * 0.28, isDealer: false)
        
        gameHUD.updateScores(playerPoints: blackjackLogic.playerA.points,
                            dealerPoints: blackjackLogic.playerB.points,
                            isGameActive: isGameActive)
    }

    private func drawHand(hand: [Card], positionY: CGFloat, isDealer: Bool) {
        let cardSpacing: CGFloat = 55
        let startX = (size.width / 2) - (CGFloat(hand.count - 1) * cardSpacing / 2)
        
        for (index, card) in hand.enumerated() {
            card.isFaceUp = !(isDealer && isGameActive && index == 1)
            
            let cardVisualNode = CardNode(card: card)
            cardVisualNode.position = CGPoint(x: startX + (CGFloat(index) * cardSpacing), y: positionY)
            cardVisualNode.zPosition = 50
            addChild(cardVisualNode)
        }
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        let touchLocation = touches.first!.location(in: self)
        let touchedNode = atPoint(touchLocation)
        
        if !isGameActive {
            startNewGame()
            return
        }
        
        if touchedNode.name == GameHUD.buttonHitName {
            if let newCard = blackjackLogic.deck.drawCard() {
                blackjackLogic.playerA.stealCard(card: newCard)
                refreshTable()
            }
            if blackjackLogic.playerA.points > 21 {
                endGame(resultMessage: "¡TE PASASTE!")
            }
        } else if touchedNode.name == GameHUD.buttonStayName {
            while blackjackLogic.playerB.points < 17 {
                if let dealerCard = blackjackLogic.deck.drawCard() {
                    blackjackLogic.playerB.stealCard(card: dealerCard)
                }
            }
            endGame(resultMessage: blackjackLogic.checkWinner())
        }
    }

    private func endGame(resultMessage: String) {
        isGameActive = false
        refreshTable()
        gameHUD.setStatusMessage(message: "\(resultMessage)\n\n(Toca para reiniciar)")
    }
}
