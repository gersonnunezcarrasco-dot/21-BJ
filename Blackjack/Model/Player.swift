import Foundation

class Player {
    var hand: [Card] = []
    var points: Int {
        return hand.reduce(0) { $0 + $1.value }
    }
    
    var visiblePoints: Int {
        return hand.filter { $0.isFaceUp }.reduce(0) { $0 + $1.value }
    }
    
    func stealCard(card: Card) {
        hand.append(card)
    }
    
    func reset() {
        hand.removeAll()
    }
}
