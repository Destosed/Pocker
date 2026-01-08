//
//  CardsView.swift
//  Pocker
//
//  Created by Nikita on 30.12.2025.
//

import SwiftUI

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
