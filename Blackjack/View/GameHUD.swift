import SpriteKit

class GameHUD: SKNode {
    private let titleLabel = SKLabelNode(fontNamed: "AvenirNext-Heavy")
    private let playerScoreLabel = SKLabelNode(fontNamed: "Arial-BoldMT")
    private let dealerScoreLabel = SKLabelNode(fontNamed: "Arial-BoldMT")
    private let statusLabel = SKLabelNode(fontNamed: "Arial-BoldMT")
    
    static let buttonHitName = "btnHit"
    static let buttonStayName = "btnStay"
    
    init(sceneSize: CGSize) {
        super.init()
        let centerX = sceneSize.width / 2
        
        addLabel(labelNode: titleLabel, text: "21 BJ", fontSize: 40, position: CGPoint(x: centerX, y: sceneSize.height * 0.9))
        addLabel(labelNode: dealerScoreLabel, text: "Crupier: ??", fontSize: 18, position: CGPoint(x: centerX, y: sceneSize.height * 0.78))
        addLabel(labelNode: playerScoreLabel, text: "Tú: 0", fontSize: 18, position: CGPoint(x: centerX, y: sceneSize.height * 0.38))
        addLabel(labelNode: statusLabel, text: "TU TURNO", fontSize: 22, position: CGPoint(x: centerX, y: sceneSize.height * 0.5), fontColor: .yellow)
        
        statusLabel.numberOfLines = 0
        statusLabel.preferredMaxLayoutWidth = sceneSize.width * 0.8
        
        createButton(name: GameHUD.buttonHitName, text: "PEDIR", x: centerX - 70, y: sceneSize.height * 0.15, backgroundColor: .systemOrange)
        createButton(name: GameHUD.buttonStayName, text: "PLANTAR", x: centerX + 70, y: sceneSize.height * 0.15, backgroundColor: .systemGreen)
    }

    private func addLabel(labelNode: SKLabelNode, text: String, fontSize: CGFloat, position: CGPoint, fontColor: UIColor = .white) {
        labelNode.text = text
        labelNode.fontSize = fontSize
        labelNode.position = position
        labelNode.fontColor = fontColor
        labelNode.zPosition = 10
        addChild(labelNode)
    }

    func updateScores(playerPoints: Int, dealerPoints: Int, isGameActive: Bool) {
        playerScoreLabel.text = "Tú: \(playerPoints)"
        dealerScoreLabel.text = isGameActive ? "Crupier: ??" : "Crupier: \(dealerPoints)"
    }

    func setStatusMessage(message: String) {
        statusLabel.text = message
    }

    private func createButton(name: String, text: String, x: CGFloat, y: CGFloat, backgroundColor: UIColor) {
        let buttonBackground = SKShapeNode(rectOf: CGSize(width: 110, height: 45), cornerRadius: 22)
        buttonBackground.name = name
        buttonBackground.fillColor = backgroundColor
        buttonBackground.position = CGPoint(x: x, y: y)
        buttonBackground.zPosition = 5
        addChild(buttonBackground)
        
        let buttonLabel = SKLabelNode(text: text)
        buttonLabel.name = name
        buttonLabel.fontSize = 16
        buttonLabel.fontName = "AvenirNext-Bold"
        buttonLabel.verticalAlignmentMode = .center
        buttonLabel.zPosition = 6
        buttonBackground.addChild(buttonLabel)
    }

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
}
