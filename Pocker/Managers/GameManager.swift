//
//  GameManager.swift
//  Pocker
//
//  Created by Никита Лужбин on 27.12.2025.
//

import Foundation

final class GameManager {
    
    func checkCombination(playerHand: [Card], tableCards: [Card]) -> Combination {
        let totalCards = playerHand + tableCards
        guard totalCards.count > 0 else { return .undetermined }
        
        let twoPairCombination = checkIsTwoPairs(cards: Set(totalCards))
        
//        let isStraight = checkIsStraight(cards: totalCards)
//        let isFlush = checkIsFlush(cards: totalCards)
//        
//        if isStraight && isFlush {
//            return .straightFlush
//        } else if isStraight {
//            return .straight
//        } else if isFlush {
//            return .flush
//        }
//        
//        if checkIsTrips(cards: totalCards) {
//            return .trips
//        }
//        
//        if checkIsPair(cards: totalCards) {
//            return .pair
//        }
//        
//        return .highCard(totalCards.max(by: { $0.rank.orderValue < $1.rank.orderValue })!)
        
        if !twoPairCombination.isEmpty {
            return .twoPairs(cards: twoPairCombination)
        }
        
        return .undetermined
    }
    
    func checkIsStraight(cards: [Card]) -> Bool {
        guard cards.count >= 5 else { return false }
        let sortedCards = cards.sorted()
        let values = sortedCards.map { $0.rank.orderValue }
        
        let windowSize = 4
        var currentIndex = 0
        
        print(values.count - windowSize)
        for i in 0..<values.count - windowSize {
            var matchedCount = 0
            for j in 0..<windowSize {
                if values[i + j + 1] - values[i + j] != 1 {
                    break
                }
                matchedCount += 1
            }
            
            if matchedCount == windowSize {
                return true
            }
        }
        
        return false
    }
    
    func checkIsFlush(cards: [Card]) -> Bool {
        guard cards.count >= 5 else { return false }
        let clubsCards = cards.filter { $0.suit == .clubs }
        let dimondsCards = cards.filter { $0.suit == .diamonds }
        let heartsCards = cards.filter { $0.suit == .hearts }
        let spadesCards = cards.filter { $0.suit == .spades }
        
        return max(clubsCards.count, dimondsCards.count, heartsCards.count, spadesCards.count) >= 5
    }
    
    func checkIsTrips(cards: [Card]) -> Bool {
        var dict: [Int: Int] = [:]
        
        cards.forEach { card in
            if let value = dict[card.rank.orderValue] {
                dict[card.rank.orderValue] = value + 1
            } else {
                dict[card.rank.orderValue] = 1
            }
        }
        
        for key in dict.keys {
            if dict[key] ?? 0 >= 3 {
                return true
            }
        }
        
        return false
    }
    
    func checkIsPair(cards: [Card]) -> Bool {
        var dict: [Int: Int] = [:]
        
        cards.forEach { card in
            if let value = dict[card.rank.orderValue] {
                dict[card.rank.orderValue] = value + 1
            } else {
                dict[card.rank.orderValue] = 1
            }
        }
        
        for key in dict.keys {
            if dict[key] ?? 0 >= 2 {
                return true
            }
        }
        
        return false
    }
    
    func checkIsTwoPairs(cards: Set<Card>) -> Set<Card> {
        
        var dict: [Rank: Int] = [:]
        let ranks: [Rank] = cards.map { $0.rank }.sorted()
        
        cards.forEach { card in
            if let value = dict[card.rank] {
                dict[card.rank] = value + 1
            } else {
                dict[card.rank] = 1
            }
        }
        
        let pairs = dict
            .filter { $0.value >= 2 }
            .keys
            .sorted()
            .suffix(2)
        
        guard pairs.count == 2 else { return [] }
        
        let involvedCards = cards.filter { pairs.contains($0.rank) }

        let outerCards = Set(cards.symmetricDifference(involvedCards).sorted().suffix(2))
        
        return involvedCards.union(outerCards)
    }
    
    func checkIsFullHouse(cards: [Card]) -> [Card] {
        return []
    }
}
