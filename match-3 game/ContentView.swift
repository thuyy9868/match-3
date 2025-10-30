//
//  ContentView.swift
//  match-3 game
//
//  Created by yangyang on 2025/10/30.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var gameState = GameState()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // 游戏标题
                Text("宝石消消乐")
                    .font(.largeTitle.bold())
                    .foregroundColor(.primary)
                    .padding(.top)
                
                // 游戏界面
                GameHUDView(gameState: gameState) {
                    gameState.resetGame()
                }
                
                // 游戏板
                GameBoardView(gameState: gameState)
                
                Spacer()
            }
            .padding()
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [Color.purple.opacity(0.1), Color.blue.opacity(0.1)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            )
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    ContentView()
}
