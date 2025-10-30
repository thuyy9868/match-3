//
//  GameBoardView.swift
//  match-3 game
//
//  Created by yangyang on 2025/10/30.
//

import SwiftUI

struct GameBoardView: View {
    @ObservedObject var gameState: GameState
    let tileSize: CGFloat = 40
    @State private var matchedPositions: Set<Position> = []
    
    var body: some View {
        VStack(spacing: 2) {
            ForEach(0..<gameState.board.rows, id: \.self) { row in
                HStack(spacing: 2) {
                    ForEach(0..<gameState.board.cols, id: \.self) { col in
                        let position = Position(row: row, col: col)
                        if let gem = gameState.board.gemAt(position) {
                            GemView(
                                gem: gem,
                                isSelected: gameState.selectedGem == position,
                                isMatched: matchedPositions.contains(position),
                                size: tileSize
                            )
                            .onTapGesture {
                                handleGemTap(at: position)
                            }
                            .transition(.scale.combined(with: .opacity))
                        } else {
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(width: tileSize, height: tileSize)
                                .cornerRadius(8)
                        }
                    }
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.brown.opacity(0.3))
        )
    }
    
    private func handleGemTap(at position: Position) {
        guard !gameState.isAnimating && !gameState.isGameOver else { return }
        
        if let selectedGem = gameState.selectedGem {
            if selectedGem == position {
                // 取消选择
                gameState.selectedGem = nil
            } else if GameEngine.canSwap(gameState.board, pos1: selectedGem, pos2: position) {
                // 执行交换
                performSwap(from: selectedGem, to: position)
            } else {
                // 选择新的宝石
                gameState.selectedGem = position
            }
        } else {
            // 选择宝石
            gameState.selectedGem = position
        }
    }
    
    private func performSwap(from pos1: Position, to pos2: Position) {
        gameState.isAnimating = true
        gameState.selectedGem = nil
        
        // 执行交换动画
        withAnimation(.easeInOut(duration: 0.3)) {
            GameEngine.swapGems(in: gameState.board, pos1: pos1, pos2: pos2)
        }
        
        // 延迟处理匹配
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.processMatches()
        }
    }
    
    private func processMatches() {
        var totalScore = 0
        
        func processRound() {
            let matches = GameEngine.findMatches(in: gameState.board)
            
            if !matches.isEmpty {
                // 显示匹配动画
                withAnimation(.easeInOut(duration: 0.3)) {
                    matchedPositions = matches
                }
                
                // 延迟后移除匹配的宝石
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    let removedCount = GameEngine.removeMatches(from: self.gameState.board, matches: matches)
                    totalScore += removedCount * 10
                    
                    // 清除匹配位置
                    self.matchedPositions.removeAll()
                    
                    // 应用重力
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                        GameEngine.applyGravity(to: self.gameState.board)
                    }
                    
                    // 延迟处理下一轮
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        processRound()
                    }
                }
            } else {
                // 没有更多匹配，更新分数和步数
                gameState.score += totalScore
                gameState.moves -= 1
                gameState.isAnimating = false
                
                // 检查游戏是否结束
                if gameState.moves <= 0 {
                    gameState.isGameOver = true
                }
            }
        }
        
        processRound()
    }
}