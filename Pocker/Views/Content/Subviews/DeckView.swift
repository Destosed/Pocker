//
//  DeckView.swift
//  Pocker
//
//  Created by Nikita on 30.12.2025.
//

import SwiftUI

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
