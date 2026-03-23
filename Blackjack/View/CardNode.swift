import SpriteKit

class CardNode: SKNode {
    
    let cardData: Card
    
    init(card: Card) {
        self.cardData = card
        super.init()
        
        setupVisuals()
    }
    
    private func setupVisuals() {
        let cardSize = CGSize(width: 45, height: 65)
        let background = SKShapeNode(rectOf: cardSize, cornerRadius: 5)
        background.fillColor = .white
        background.strokeColor = .gray
        background.lineWidth = 1
        addChild(background)
        
        if cardData.isFaceUp {
            let label = SKLabelNode(fontNamed: "Arial-BoldMT")
            label.text = "\(cardData.name)\n\(cardData.symbol)"
            label.fontSize = 16
            label.numberOfLines = 0
            label.fontColor = (cardData.symbol == "♥️" || cardData.symbol == "♦️") ? .red : .black
            label.verticalAlignmentMode = .center
            addChild(label)
        } else {
            let pattern = SKLabelNode(text: "??")
            pattern.fontColor = .white
            pattern.verticalAlignmentMode = .center
            addChild(pattern)
        }
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
