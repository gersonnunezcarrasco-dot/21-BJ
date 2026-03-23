import Foundation

class Deck {
    private var cards: [Card] = []
    
    init() {
        createFullDeck()
    }
    
    func createFullDeck() {
        cards.removeAll()
        let names = ["A", "2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K"]
        let values = [11, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 10, 10]
        let symbols = ["♥️", "♦️", "♠️", "♣️"]
        
        for s in symbols {
            for (index, n) in names.enumerated(){
                let newCard = Card(value: values[index], name: n, symbol: s)
                cards.append(newCard)
            }
        }
        cards.shuffle()
    }
    func drawCard() -> Card? {
        return cards.isEmpty ? nil : cards.removeLast()
    }
}

















/*
struct CardData {
    let nombre: String
    let tipo: String
    let valor: Int
}

class Deck {
    var cartas: [CardData] = []
    
    init() {
        let nombres = ["A", "2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K"]
        let valores = [11, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 10, 10]
        let tipos = ["♥️", "♦️", "♠️", "♣️"]
        
        for tipo in tipos {
            for (index, nombre) in nombres.enumerated() {
                let nuevaCarta = CardData(nombre: nombre, tipo: tipo, valor: valores[index])
                cartas.append(nuevaCarta)
            }
        }
        cartas.shuffle()
    }
    func entregarCarta() -> CardData? {
        if cartas.isEmpty { return nil}
        return cartas.removeLast()
    }
}
*/
