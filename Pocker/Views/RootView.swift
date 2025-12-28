//
//  RootView.swift
//  Pocker
//
//  Created by Никита Лужбин on 28.12.2025.
//

import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            ContentView()
                .tabItem {
                    Text("Game")
                }
            
            DebugView()
                .tabItem {
                    Text("Debug")
                }
        }
    }
}

#Preview {
    RootView()
}
