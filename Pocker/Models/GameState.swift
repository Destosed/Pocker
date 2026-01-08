//
//  GameState.swift
//  Pocker
//
//  Created by Nikita on 30.12.2025.
//


enum GameState: CaseIterable {
    case unstarted
    case blinds
    case cardsDealt
    case flop
    case turn
    case river
    
    mutating func next() {
        let allCases = GameState.allCases
        let currentIndex = allCases.firstIndex(of: self)!
        self = allCases[(currentIndex + 1) % allCases.count]
    }
}