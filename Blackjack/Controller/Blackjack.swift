import Foundation

class Blackjack {
    var deck = Deck()
    var playerA = Player()
    var playerB = Player() // crupier
    
    func startGame() {
        resetGame()
        
        for _ in 1...2 {
            if let c1 = deck.drawCard() { playerA.stealCard(card: c1)}
            if let c2 = deck.drawCard() { playerB.stealCard(card: c2)}
        }
    }
    
    func resetGame() {
        deck.createFullDeck()
        playerA.reset()
        playerB.reset()
    }
    
    func checkWinner() -> String {
        let pA = playerA.points
        let pB = playerB.points
        
        if pA > 21 { return "Jugador A se paso. Gano Crupier."}
        if pB > 21 { return "Crupier se paso. Gano Jugador A."}
        if pA > pB { return "Ganador: Jugador A."}
        if pB > pA { return "Ganador: Crupier."}
        return "Empate"
    }
}
