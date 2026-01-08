//
//  BottomFieldView.swift
//  Pocker
//
//  Created by Nikita on 30.12.2025.
//

import SwiftUI

struct BottomFieldView: View {
    
    let cards: [Card]
    
    var body: some View {
        HStack(alignment: .center, spacing: 10) {
            Spacer()
            ForEach(cards) { card in
                CardView(card: card, isHidden: false)
                    .aspectRatio(0.6, contentMode: .fit)
                    .frame(maxHeight: 100)
            }
            Spacer()
        }
        .padding(.horizontal, 15)
    }
}
