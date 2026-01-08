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
    @State var tableCards: [Card] = [
        .init(suit: .clubs, rank: .ace),
        .init(suit: .diamonds, rank: .number(8)),
        .init(suit: .diamonds, rank: .number(5)),
        .init(suit: .spades, rank: .number(4)),
    ]
    @State var playerCards: [Card] = [
        .init(suit: .diamonds, rank: .number(2)),
        .init(suit: .hearts, rank: .queen)
    ]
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
        NavigationStack {
            VStack(spacing: 50) {
                HStack {
                    ForEach(Array(tableCards.enumerated()), id: \.offset) { index, card in
                        CardView(card: card, isHidden: false)
                            .offset(y: currentCombination.cards().contains(card) ? -10 : 0)
                            .shadow(color: .yellow, radius: currentCombination.cards().contains(card) ? 5 : 0)
                            .aspectRatio(0.7, contentMode: .fit)
                            .onTapGesture {
                                guard tableCards.count < 5 else { return }
                                selectedPosition = .table(index)
                            }
                    }

                    if tableCards.count < 5 {
                        ForEach(tableCards.count..<5, id: \.self) { index in
                            DiagonalStripesView()
                                .aspectRatio(0.7, contentMode: .fit)
                                .cornerRadius(20)
                                .onTapGesture {
                                    guard tableCards.count < 5 else { return }
                                    selectedPosition = .table(index)
                                }
                        }
                    }
                }
                .frame(maxHeight: 100)
                .padding(.horizontal, 20)

                Text("Combination: " + currentCombination.description)
                    .bold()

                HStack {
                    ForEach(Array(playerCards.enumerated()), id: \.offset) { index, card in
                        CardView(card: card, isHidden: false)
                            .offset(y: currentCombination.cards().contains(card) ? -10 : 0)
                            .shadow(color: .yellow, radius: currentCombination.cards().contains(card) ? 5 : 0)
                            .aspectRatio(0.6, contentMode: .fit)
                            .frame(maxHeight: 100)
                            .onTapGesture {
                                guard playerCards.count < 2 else { return }
                                selectedPosition = .player(index)
                            }
                    }

                    if playerCards.count < 2 {
                        ForEach(playerCards.count..<2, id: \.self) { index in
                            DiagonalStripesView()
                                .aspectRatio(0.6, contentMode: .fit)
                                .frame(maxHeight: 100)
                                .cornerRadius(20)
                                .onTapGesture {
                                    guard playerCards.count < 2 else { return }
                                    selectedPosition = .player(index)
                                }
                        }
                    }
                }
                .padding(.horizontal, 20)
            }
            .toolbar(content: {
                Button {
                    refresh()
                } label: {
                    Image(systemName: "arrow.clockwise")
                }

            })
            .navigationTitle("Preview")
            .sheet(item: $selectedPosition) { position in
                CardPickerView(position: position, tableCards: $tableCards, playerCards: $playerCards)
            }
            .onChange(of: [tableCards, playerCards], { old, new in
                calculateCombination()
            })
        }
    }
    
    private func calculateCombination() {
        self.currentCombination = GameManager().checkCombination(playerHand: playerCards, tableCards: tableCards)
    }

    private func refresh() {
        tableCards.removeAll()
        playerCards.removeAll()
    }
}

// Card Picker Screen
struct CardPickerView: View {

    let position: DebugView.CardPosition
    @Binding var tableCards: [Card]
    @Binding var playerCards: [Card]
    @Environment(\.dismiss) var dismiss
    @State var isSortedBySuite = false

    var allCards: [Card] {
        let allCards = Deck.getAllCards()
        return isSortedBySuite ? allCards : allCards.sorted(by: { $0.rank > $1.rank })
    }

    var body: some View {
        NavigationView {
            ScrollView {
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
                ToolbarItem(placement: .topBarLeading) {
                    Button(isSortedBySuite ? "By rank" : "By suit") {
                        isSortedBySuite.toggle()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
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
