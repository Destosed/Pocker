//
//  MiddleFieldView.swift
//  Pocker
//
//  Created by Nikita on 30.12.2025.
//

import SwiftUI

struct MiddleFieldView: View {
    let deck: Deck
    let tableCards: [Card]
    
    var body: some View {
        HStack {
            ForEach(tableCards) { card in
                CardView(card: card, isHidden: false)
                    .aspectRatio(0.6, contentMode: .fit)
                    .frame(maxHeight: 100)
            }
            Spacer()
            DeckView(deck: deck)
                .aspectRatio(0.6, contentMode: .fit)
                .frame(maxHeight: 100)
        }
        .padding(.horizontal, 15)
    }
}

#Preview {
    MiddleFieldView(
        deck: .init(), tableCards: [
            .init(suit: .clubs, rank: .ace),
            .init(suit: .clubs, rank: .ace),
            .init(suit: .clubs, rank: .ace),
            .init(suit: .clubs, rank: .ace),
            .init(suit: .clubs, rank: .ace),
        ]
    )
}

//.aspectRatio(0.6, contentMode: .fit)
//.frame(maxHeight: 100)
