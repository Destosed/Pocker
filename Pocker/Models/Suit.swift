//
//  Suit.swift
//  Pocker
//
//  Created by Никита Лужбин on 27.12.2025.
//

import SwiftUI

enum Suit: CaseIterable, CustomStringConvertible {
    
    var description: String {
        switch self {
        case .spades: "♠"
        case .hearts: "♥"
        case .diamonds: "♦"
        case .clubs: "♣"
        }
    }
    
    var color: Color {
        switch self {
        case .spades: return .black
        case .hearts: return .red
        case .diamonds: return .red
        case .clubs: return .black
        }
    }
    
    case spades
    case hearts
    case diamonds
    case clubs
}

extension Suit: Hashable {
    
}
