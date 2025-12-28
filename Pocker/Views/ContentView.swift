//
//  ContentView.swift
//  Pocker
//
//  Created by Никита Лужбин on 27.12.2025.
//

import SwiftUI
import Stripes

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

struct ContentView: View {
    
    @State var gameState: GameState = .blinds
    @State var deck = Deck()
    @State private var enemyCards: [Card] = [] // [.init(suit: .diamonds, rank: .ace), .init(suit: .hearts, rank: .jack)]
    @State private var tableCards: [Card] = [] /* [
        .init(suit: .diamonds, rank: .ace), .init(suit: .hearts, rank: .jack),
        .init(suit: .diamonds, rank: .ace), .init(suit: .hearts, rank: .jack),
        .init(suit: .diamonds, rank: .ace)
    ] */
    @State private var playerCards: [Card] = [] // [.init(suit: .diamonds, rank: .king), .init(suit: .hearts, rank: .number(10))]
    @State private var isDealing = false
    
    var body: some View {
        ZStack {
            VStack {
                TopFieldView(cards: enemyCards)
                    .offset(y: -80)
                Spacer()
                MiddleFieldView(deck: deck, tableCards: tableCards)
                    .onTapGesture {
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
                Spacer()
                BottomFieldView(cards: playerCards)
                    .offset(y: 80)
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
//        ZStack {
//            VStack(spacing: 40) {
//                HStack(spacing: -200) {
//                    ForEach(topCards) { card in
//                        CardView(card: card, isHidden: true)
//                            .transition(.move(edge: .bottom).combined(with: .opacity))
//                            .frame(maxHeight: 100)
//                    }
//                }
//                
//                Spacer()
//                
//                HStack {
//                    Spacer()
//                    DeckView(deck: deck)
//                        .frame(width: 50, height: 50)
//                        .onTapGesture {
//                            dealCards()
//                        }
//                }
//                
//                Spacer()
//                
//                HStack(spacing: 10) {
//                    ForEach(bottomCards) { card in
//                        CardView(card: card, isHidden: false)
//                            .transition(.move(edge: .top).combined(with: .opacity))
//                            .frame(maxHeight: 100)
//                    }
//                }
//            }
//            .padding()
//        }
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
}

struct TopFieldView: View {
    
    let cards: [Card]
    
    var body: some View {
        HStack(spacing: -80) {
            ForEach(cards) { card in
                CardView(card: card, isHidden: false)
                    .frame(width: 100, height: 130)
            }
        }
    }
}

struct MiddleFieldView: View {
    let deck: Deck
    let tableCards: [Card]
    
    var body: some View {
        HStack {
            ForEach(tableCards) { card in
                CardView(card: card, isHidden: false)
                    .frame(width: 100, height: 130)
            }
            Spacer()
            DeckView(deck: deck)
                .frame(width: 50, height: 60)
        }
        .padding(.horizontal, 15)
    }
}

struct BottomFieldView: View {
    
    let cards: [Card]
    
    var body: some View {
        HStack(alignment: .center) {
            Spacer()
            ForEach(cards) { card in
                CardView(card: card, isHidden: false)
                    .frame(width: 100, height: 130)
            }
            Spacer()
        }
        .padding(.horizontal, 15)
    }
}

struct DeckView: View {
    let deck: Deck
    
    var body: some View {
        ZStack {
            ForEach(0..<min(deck.cards.count, 5), id: \.self) { index in
                CardView(
                    card: deck.cards[index],
                    isHidden: true
                )
                .offset(
                    x: CGFloat(index) * 2,
                    y: CGFloat(index) * 2
                )
            }
        }
    }
}

struct CardsView: View {
    
    @State var deck = Deck()
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 4), spacing: 10) {
                ForEach(deck.cards) { card in
                    CardView(card: card, isHidden: false)
                }
            }
            .padding(20)
        }
    }
}

struct CardView: View {
    
    let card: Card
    let isHidden: Bool
    
    var body: some View {
        ZStack {
            VStack {
                HStack {
                    Text(card.suit.description).foregroundStyle(card.suit.color)
                    Spacer()
                    Text(card.suit.description).foregroundStyle(card.suit.color)
                }
                Spacer()
                Text(card.rank.description).bold().foregroundStyle(card.suit.color)
                    .offset(y: -20)
                Spacer()
                HStack {
                    Text(card.suit.description).foregroundStyle(card.suit.color)
                    Spacer()
                    Text(card.suit.description).foregroundStyle(card.suit.color)
                }
                
            }
            .padding(5)
            .background(.white)
            
            if isHidden {
                Color.red.overlay { DiagonalStripesView() }
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.black, lineWidth: 1)
        }
    }
}

#Preview {
    ContentView()
}
