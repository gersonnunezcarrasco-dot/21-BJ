import SpriteKit

class Card {
    let value: Int
    let name: String
    let symbol: String
    var isFaceUp: Bool = true
    
    init(value: Int, name: String, symbol: String) {
        self.value = value
        self.name = name
        self.symbol = symbol
    }
}






















/*
class Card: SKNode {
    
    init(texto: String, esRojo: Bool) {
        super.init()
        
        let fondo = SKShapeNode(rectOf: CGSize(width: 60, height: 90), cornerRadius: 8)
        fondo.fillColor = .white
        fondo.strokeColor = .black
        addChild(fondo)
        
        let etiqueta = SKLabelNode(fontNamed: "Arial-BoldMT")
        etiqueta.text = texto
        etiqueta.fontColor = esRojo ? .red : .black
        etiqueta.fontSize = 24
        etiqueta.verticalAlignmentMode = .center
        addChild(etiqueta)
    }
    
    required init?(coder aDecoder: NSCoder) { fatalError() }
}
*/
