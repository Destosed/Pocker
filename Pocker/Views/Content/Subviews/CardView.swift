//
//  CardView.swift
//  Pocker
//
//  Created by Nikita on 30.12.2025.
//

import SwiftUI
import Stripes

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
                .padding([.horizontal, .top], 5)
                Spacer()
                Text(card.rank.description).font(.system(size: 35)).foregroundStyle(card.suit.color)
                    .bold()
                Spacer()
                HStack {
                    Text(card.suit.description).foregroundStyle(card.suit.color)
                    Spacer()
                    Text(card.suit.description).foregroundStyle(card.suit.color)
                }
                .padding([.horizontal, .bottom], 5)
            }
            .background(.white)
            if isHidden {
                Color.red.overlay { DiagonalStripesView() }
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(.black, lineWidth: 1)
        )
    }
}

#Preview {
    CardView(card: .init(suit: .diamonds, rank: .number(10)), isHidden: false)
//        .frame(width: 50, height: 10)
        .aspectRatio(0.7, contentMode: .fit)
        .frame(maxHeight: 100)
        .padding(20)
}
