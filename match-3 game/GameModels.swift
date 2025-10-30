//
//  GameModels.swift
//  match-3 game
//
//  Created by yangyang on 2025/10/30.
//

import Foundation
import SwiftUI
import Combine

enum GemType: Int, CaseIterable {
    case red = 0
    case blue = 1
    case green = 2
    case yellow = 3
    case purple = 4
    case orange = 5
    
    var color: String {
        switch self {
        case .red: return "red"
        case .blue: return "blue"
        case .green: return "green"
        case .yellow: return "yellow"
        case .purple: return "purple"
        case .orange: return "orange"
        }
    }
    
    var systemImage: String {
        switch self {
        case .red: return "diamond.fill"
        case .blue: return "diamond.fill"
        case .green: return "diamond.fill"
        case .yellow: return "diamond.fill"
        case .purple: return "diamond.fill"
        case .orange: return "diamond.fill"
        }
    }
}

struct Position: Hashable {
    let row: Int
    let col: Int
}

struct Gem: Identifiable {
    let id = UUID()
    let type: GemType
    let position: Position
}

class GameBoard {
    let rows: Int
    let cols: Int
    var board: [[Gem?]]
    
    init(rows: Int = 8, cols: Int = 8) {
        self.rows = rows
        self.cols = cols
        self.board = Array(repeating: Array(repeating: nil, count: cols), count: rows)
    }
    
    func gemAt(_ position: Position) -> Gem? {
        guard position.row >= 0 && position.row < rows &&
              position.col >= 0 && position.col < cols else {
            return nil
        }
        return board[position.row][position.col]
    }
    
    func setGem(_ gem: Gem?, at position: Position) {
        guard position.row >= 0 && position.row < rows &&
              position.col >= 0 && position.col < cols else {
            return
        }
        board[position.row][position.col] = gem
    }
    
    func generateRandomGem(at position: Position) -> Gem {
        let randomType = GemType.allCases.randomElement()!
        return Gem(type: randomType, position: position)
    }
    
    func fillBoard() {
        for row in 0..<rows {
            for col in 0..<cols {
                let position = Position(row: row, col: col)
                let gem = generateRandomGem(at: position)
                board[row][col] = gem
            }
        }
    }
}

class GameState: ObservableObject {
    @Published var board: GameBoard
    @Published var score: Int = 0
    @Published var moves: Int = 30
    @Published var selectedGem: Position?
    @Published var isGameOver: Bool = false
    @Published var isAnimating: Bool = false
    
    init() {
        self.board = GameBoard()
        self.board.fillBoard()
    }
    
    func resetGame() {
        score = 0
        moves = 30
        selectedGem = nil
        isGameOver = false
        isAnimating = false
        board = GameBoard()
        board.fillBoard()
    }
}