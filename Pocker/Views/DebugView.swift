//
//  DebugView.swift
//  Pocker
//
//  Created by Никита Лужбин on 28.12.2025.
//

import SwiftUI
import Stripes

struct DebugView: View {
    @State var currentCombination: Combination = .undetermined
    @State var tableCards: [Card] = [.init(suit: .clubs, rank: .ace)]
    @State var playerCards: [Card] = [.init(suit: .diamonds, rank: .king)]
    @State private var selectedPosition: CardPosition?
    
    enum CardPosition: Identifiable {

        case table(Int)
        case player(Int)
        
        var id: String {
            switch self {
            case .table(let index): return "table_\(index)"
            case .player(let index): return "player_\(index)"
            }
        }
    }
    
    var body: some View {
        VStack {
            HStack {
                ForEach(Array(tableCards.enumerated()), id: \.offset) { index, card in
                    CardView(card: card, isHidden: false)
                        .frame(width: 100, height: 130)
                        .offset(y: currentCombination.cards().contains(card) ? -10 : 0)
                        .onTapGesture {
                            selectedPosition = .table(index)
                        }
                }
                
                if tableCards.count < 5 {
                    ForEach(tableCards.count..<5, id: \.self) { index in
                        DiagonalStripesView()
                            .frame(width: 100, height: 130)
                            .cornerRadius(20)
                            .onTapGesture {
                                selectedPosition = .table(index)
                            }
                    }
                }
            }
            
            Text(currentCombination.description)
                .bold()
            
            HStack {
                ForEach(Array(playerCards.enumerated()), id: \.offset) { index, card in
                    CardView(card: card, isHidden: false)
                        .frame(width: 100, height: 130)
                        .offset(y: currentCombination.cards().contains(card) ? -10 : 0)
                        .onTapGesture {
                            selectedPosition = .player(index)
                        }
                }
                
                if playerCards.count < 2 {
                    ForEach(playerCards.count..<2, id: \.self) { index in
                        DiagonalStripesView()
                            .frame(width: 100, height: 130)
                            .cornerRadius(20)
                            .onTapGesture {
                                selectedPosition = .player(index)
                            }
                    }
                }
            }
        }
        .sheet(item: $selectedPosition) { position in
            CardPickerView(position: position, tableCards: $tableCards, playerCards: $playerCards)
        }
        .onChange(of: [tableCards, playerCards], { old, new in
            calculateCombination()
        })
    }
    
    private func calculateCombination() {
        self.currentCombination = GameManager().checkCombination(playerHand: playerCards, tableCards: tableCards)
    }
}

// Card Picker Screen
struct CardPickerView: View {
    let position: DebugView.CardPosition
    @Binding var tableCards: [Card]
    @Binding var playerCards: [Card]
    @Environment(\.dismiss) var dismiss
    
    let allCards = Deck.getAllCards()
    
    var body: some View {
        NavigationView {
            ScrollView {
                Text("Here")
                LazyVGrid(
                    columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ],
                    spacing: 10
                ) {
                    ForEach(allCards) { card in
                        CardView(card: card, isHidden: false)
                            .opacity(!tableCards.contains(card) && !playerCards.contains(card) ? 1 : 0.3)
                            .onTapGesture {
                                if !tableCards.contains(card), !playerCards.contains(card) {
                                    selectCard(card)
                                    dismiss()
                                }
                            }
                    }
                }
                .padding()
            }
            .navigationTitle("Select Card")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .onAppear {
                print("Appear")
            }
        }
    }
    
    private func selectCard(_ card: Card) {
        switch position {
        case .table(let index):
            tableCards.append(card)
        case .player(let index):
            playerCards.append(card)
        }
    }
}

#Preview {
    DebugView()
}
