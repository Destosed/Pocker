//
//  Deck.swift
//  Pocker
//
//  Created by Никита Лужбин on 27.12.2025.
//


struct Deck {
    
    private(set) var cards: [Card]
    
    static func getAllCards() -> [Card] {
        var tempCards: [Card] = []
        for suit in Suit.allCases {
            for rank in Rank.allCases {
                tempCards.append(.init(suit: suit, rank: rank))
            }
        }
        return tempCards
    }
    
    init(cards: [Card]) {
        self.cards = cards
    }
    
    init() {
        cards = []
        for suit in Suit.allCases {
            for rank in Rank.allCases {
                cards.append(.init(suit: suit, rank: rank))
            }
        }
        shuffle()
    }
    
    mutating func shuffle() {
        cards.shuffle()
    }
    
    mutating func popCard() -> Card {
        cards.removeFirst()
    }
}
