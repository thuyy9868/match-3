//
//  GameHUDView.swift
//  match-3 game
//
//  Created by yangyang on 2025/10/30.
//

import SwiftUI

struct GameHUDView: View {
    @ObservedObject var gameState: GameState
    let onReset: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            // 分数和步数
            HStack {
                VStack(alignment: .leading) {
                    Text("分数")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(gameState.score)")
                        .font(.title.bold())
                        .foregroundColor(.primary)
                }
                
                Spacer()
                
                VStack(alignment: .trailing) {
                    Text("剩余步数")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(gameState.moves)")
                        .font(.title.bold())
                        .foregroundColor(gameState.moves <= 5 ? .red : .primary)
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemBackground))
                    .shadow(radius: 2)
            )
            
            // 游戏结束界面
            if gameState.isGameOver {
                GameOverView(score: gameState.score, onReset: onReset)
            }
        }
    }
}

struct GameOverView: View {
    let score: Int
    let onReset: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            Text("游戏结束！")
                .font(.largeTitle.bold())
                .foregroundColor(.red)
            
            Text("最终分数：\(score)")
                .font(.title2)
                .foregroundColor(.primary)
            
            Button(action: onReset) {
                HStack {
                    Image(systemName: "arrow.clockwise")
                    Text("重新开始")
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .shadow(radius: 10)
        )
    }
}