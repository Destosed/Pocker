//
//  Card.swift
//  Pocker
//
//  Created by Никита Лужбин on 27.12.2025.
//


struct Card: Identifiable {
    let suit: Suit
    let rank: Rank
    
    var id: Int {
        suit.description.hashValue &+ rank.description.hashValue
    }
}

extension Card: Comparable {
    static func < (lhs: Card, rhs: Card) -> Bool {
        return lhs.rank < rhs.rank
    }
    
    static func == (lhs: Card, rhs: Card) -> Bool {
        return lhs.rank == rhs.rank && lhs.suit == rhs.suit
    }
}

extension Card: Hashable {
    
}

extension Card: CustomStringConvertible {
    var description: String {
        return "\(rank) \(suit)"
    }
}
