//
//  Rank.swift
//  Pocker
//
//  Created by Никита Лужбин on 27.12.2025.
//


enum Rank: CaseIterable, CustomStringConvertible {
    
    static var allCases: [Rank] = {
        var ranks: [Rank] = []
        
        ranks.append(contentsOf: [.ace, .king, .queen, .jack])
        ranks.append(contentsOf: (2...10).map { .number($0) })
        
        return ranks
    }()
    
    var description: String {
        switch self {
        case .ace: "Ace"
        case .king: "King"
        case .queen: "Queen"
        case .jack: "Jack"
        case .number(let int): "\(int)"
        }
    }
    
    case ace
    case king
    case queen
    case jack
    case number(Int)
}

extension Rank: Comparable {
    static func < (lhs: Rank, rhs: Rank) -> Bool {
        let lhsValue = lhs.orderValue
        let rhsValue = rhs.orderValue
        return lhsValue < rhsValue
    }
    
    static func == (lhs: Rank, rhs: Rank) -> Bool {
        switch (lhs, rhs) {
        case (.ace, .ace),
             (.king, .king),
             (.queen, .queen),
             (.jack, .jack):
            return true
        case (.number(let leftInt), .number(let rightInt)):
            return leftInt == rightInt
        default:
            return false
        }
    }
    
    public var orderValue: Int {
        switch self {
        case .ace: return 14
        case .king: return 13
        case .queen: return 12
        case .jack: return 11
        case .number(let value): return value
        }
    }
}

extension Rank: Hashable {
    
}
