//
//  TopFieldView.swift
//  Pocker
//
//  Created by Nikita on 30.12.2025.
//

import SwiftUI

struct TopFieldView: View {
    
    let cards: [Card]
    
    var body: some View {
        HStack(spacing: -50) {
            ForEach(cards) { card in
                CardView(card: card, isHidden: true)
                    .aspectRatio(0.6, contentMode: .fit)
                    .frame(maxHeight: 100)
            }
        }
    }
}
