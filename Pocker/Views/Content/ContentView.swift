//
//  ContentView.swift
//  Pocker
//
//  Created by Никита Лужбин on 27.12.2025.
//

import SwiftUI

struct ContentView: View {
    
    @State private var gameState: GameState = .blinds
    @State private var deck = Deck()
    @State private var isDealing = false

    @State var enemyCards: [Card] = []
    @State var tableCards: [Card] = []
    @State var playerCards: [Card] = []
    
    var body: some View {
        ZStack {
            VStack {
                TopFieldView(cards: enemyCards)
                    .offset(y: -80)
                Spacer()
                MiddleFieldView(deck: deck, tableCards: tableCards)
                    .onTapGesture {
                        handleTapGesture()
                    }
                Spacer()
                BottomFieldView(cards: playerCards)
            }
            
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Text(
                        GameManager()
                            .checkCombination(playerHand: playerCards, tableCards: tableCards)
                            .description
                    )
                }
            }
        }
        .background(.gray.opacity(0.3))
    }
    
    private func dealCards() {
        guard !isDealing, deck.cards.count >= 4 else { return }
        
        isDealing = true
        
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7).delay(0)) {
            let topCard1 = deck.popCard()
            enemyCards.append(topCard1)
        }
        
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7).delay(0.1)) {
            let topCard2 = deck.popCard()
            enemyCards.append(topCard2)
        }
        
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7).delay(0.2)) {
            let bottomCard1 = deck.popCard()
            playerCards.append(bottomCard1)
        }
        
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7).delay(0.3)) {
            let bottomCard2 = deck.popCard()
            playerCards.append(bottomCard2)
            isDealing = false
        }
    }
    
    private func revealCards(amount: Int) {
        withAnimation(.easeInOut) {
            for _ in 0..<amount {
                self.tableCards.append(self.deck.popCard())
            }
        }
    }

    private func handleTapGesture() {
        switch gameState {
        case .unstarted:
            gameState.next()
        case .blinds:
            gameState.next()
            dealCards()
        case .cardsDealt:
            gameState.next()
            revealCards(amount: 3)
        case .flop:
            gameState.next()
            revealCards(amount: 1)
        case .turn:
            gameState.next()
            revealCards(amount: 1)
        case .river:
            withAnimation {
                enemyCards.removeAll()
                tableCards.removeAll()
                playerCards.removeAll()
                deck = Deck()
                gameState = .blinds
            }
        }
    }
}

#Preview {
    ContentView(
        enemyCards: [
            .init(suit: .diamonds, rank: .ace),
            .init(suit: .spades, rank: .number(9))
        ],
        tableCards: [
            .init(suit: .diamonds, rank: .ace),
            .init(suit: .diamonds, rank: .number(3)),
            .init(suit: .diamonds, rank: .number(5)),
            .init(suit: .diamonds, rank: .number(10)),
            .init(suit: .clubs, rank: .jack)
        ],
        playerCards: [
            .init(suit: .clubs, rank: .king),
            .init(suit: .clubs, rank: .ace)
        ]
    )
}
