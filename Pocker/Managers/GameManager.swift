//
//  GameManager.swift
//  Pocker
//
//  Created by Никита Лужбин on 27.12.2025.
//

import Foundation

final class GameManager {
    
    func checkCombination(playerHand: [Card], tableCards: [Card]) -> Combination {
        let totalCards = Set(playerHand + tableCards)
        guard totalCards.count > 0 else { return .undetermined }

        let flushCombination = checkIsFlush(cards: totalCards)
        let straightCombination = checkIsStraight(cards: Array(totalCards))
        let tripsCombination = checkIsTrips(cards: totalCards)
        let twoPairCombination = checkIsTwoPairs(cards: totalCards)
        let pairCombination = checkIsPair(cards: totalCards)

        if !flushCombination.isEmpty {
            return .flush(cards: flushCombination)
        }

        if !straightCombination.isEmpty {
            return .straight(cards: Set(straightCombination))
        }

        if !tripsCombination.isEmpty {
            return .trips(cards: tripsCombination)
        }

        if !twoPairCombination.isEmpty {
            return .twoPairs(cards: twoPairCombination)
        }

        if !pairCombination.isEmpty {
            return .pair(cards: pairCombination)
        }

        return .undetermined
    }

    func checkIsFullHouse(cards: Set<Card>) -> Set<Card> {
        print("Check is pair")

        var dict: [Rank: Int] = [:]

        cards.forEach { card in
            if let value = dict[card.rank] {
                dict[card.rank] = value + 1
            } else {
                dict[card.rank] = 1
            }
        }

        print("Dict: \(dict)")

        let pairs = dict
            .filter { $0.value >= 2 }
            .keys
            .sorted()
            .suffix(1)

        print("Pairs: \(pairs)")

        guard pairs.count == 1 else { return [] }

        let involvedCards = cards.filter { pairs.contains($0.rank) }

        print("Involved cards: \(involvedCards)")

        let outerCards = Set(cards.symmetricDifference(involvedCards).sorted().suffix(5 - involvedCards.count))

        print("Outer cards: \(outerCards)")

        print("Final cards: \(involvedCards.union(outerCards))")

        return involvedCards.union(outerCards)
    }

    func checkIsStraight(cards: [Card]) -> [Card] {
        guard cards.count >= 5 else { return [] }
        let sortedCards = cards.sorted()
        let values = sortedCards.map { $0.rank.orderValue }
        
        let windowSize = 5

        for i in 0..<values.count - windowSize {

            var windowArray: [Card] = []

            for j in 0..<windowSize {
                let currentIndex = i + j
                let nextIndex = i + j + 1

                if values[nextIndex] - values[currentIndex] != 1 {
                    break
                }
                windowArray.append(cards[currentIndex])
            }
            
            if windowArray.count == 5 {
                return windowArray
            }
        }
        
        return []
    }
    
    func checkIsFlush(cards: Set<Card>) -> Set<Card> {
        guard
            cards.count >= 5
        else {
            return []
        }

        let clubsCards = cards.filter { $0.suit == .clubs }
        let dimondsCards = cards.filter { $0.suit == .diamonds }
        let heartsCards = cards.filter { $0.suit == .hearts }
        let spadesCards = cards.filter { $0.suit == .spades }

        guard
            let max = [clubsCards, dimondsCards, heartsCards, spadesCards].max(by: { $0.count < $1.count }),
            max.count == 5
        else {
            return []
        }

        return Set(max)
    }
    
    func checkIsTrips(cards: Set<Card>) -> Set<Card> {
        var dict: [Rank: Int] = [:]

        cards.forEach { card in
            if let value = dict[card.rank] {
                dict[card.rank] = value + 1
            } else {
                dict[card.rank] = 1
            }
        }

        let pairs = dict
            .filter { $0.value >= 3 }
            .keys
            .sorted()
            .suffix(1)

        guard pairs.count == 1 else { return [] }

        let involvedCards = cards.filter { pairs.contains($0.rank) }

        let outerCards = Set(cards.symmetricDifference(involvedCards).sorted().suffix(5 - involvedCards.count))

        return involvedCards.union(outerCards)
    }
    
    func checkIsPair(cards: Set<Card>) -> Set<Card> {
        print("Check is pair")

        var dict: [Rank: Int] = [:]

        cards.forEach { card in
            if let value = dict[card.rank] {
                dict[card.rank] = value + 1
            } else {
                dict[card.rank] = 1
            }
        }

        print("Dict: \(dict)")

        let pairs = dict
            .filter { $0.value >= 2 }
            .keys
            .sorted()
            .suffix(1)

        print("Pairs: \(pairs)")

        guard pairs.count == 1 else { return [] }

        let involvedCards = cards.filter { pairs.contains($0.rank) }

        print("Involved cards: \(involvedCards)")

        let outerCards = Set(cards.symmetricDifference(involvedCards).sorted().suffix(5 - involvedCards.count))

        print("Outer cards: \(outerCards)")

        print("Final cards: \(involvedCards.union(outerCards))")

        return involvedCards.union(outerCards)
    }
    
    func checkIsTwoPairs(cards: Set<Card>) -> Set<Card> {

        var dict: [Rank: Int] = [:]
        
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

        guard pairs.count == 2 else { print("Final cards combination: []") ; return [] }

        let involvedCards = cards.filter { pairs.contains($0.rank) }

        let outerCards = Set(cards.symmetricDifference(involvedCards).sorted().suffix(5 - involvedCards.count))

        return involvedCards.union(outerCards)
    }
    
    func checkIsFullHouse(cards: [Card]) -> [Card] {
        return []
    }
}
