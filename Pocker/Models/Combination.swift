//
//  Combination.swift
//  Pocker
//
//  Created by Никита Лужбин on 27.12.2025.
//

import Foundation

enum Combination: CustomStringConvertible {
    
    var description: String {
        switch self {
        case .undetermined: "Undetermined"
        case .highCard: "High card"
        case .pair: "Pair"
        case .twoPairs: "Two pairs"
        case .trips: "Trips"
        case .straight: "Straight"
        case .flush: "Flush"
        case .fullHouse: "Full House"
        case .fourOfAKind: "Quad"
        case .straightFlush: "Straight Flush"
        }
    }
    
    case undetermined
    case highCard(cards: Set<Card>)
    case pair(cards: Set<Card>)
    case twoPairs(cards: Set<Card>)
    case trips(cards: Set<Card>)
    case straight(cards: Set<Card>)
    case flush(cards: Set<Card>)
    case fullHouse(cards: Set<Card>)
    case fourOfAKind(cards: Set<Card>)
    case straightFlush(cards: Set<Card>)
    
    func cards() -> Set<Card> {
        switch self {
        case .undetermined:
            return []
        case .highCard(let cards):
            return cards
        case .pair(let cards):
            return cards
        case .twoPairs(let cards):
            return cards
        case .trips(let cards):
            return cards
        case .straight(let cards):
            return cards
        case .flush(let cards):
            return cards
        case .fullHouse(let cards):
            return cards
        case .fourOfAKind(let cards):
            return cards
        case .straightFlush(let cards):
            return cards
        }
    }
}

extension Combination: Equatable {

}
