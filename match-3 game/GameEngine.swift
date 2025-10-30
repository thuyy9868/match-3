//
//  GameEngine.swift
//  match-3 game
//
//  Created by yangyang on 2025/10/30.
//

import Foundation

class GameEngine {
    
    static func findMatches(in board: GameBoard) -> Set<Position> {
        var matches = Set<Position>()
        
        // 检查水平匹配
        for row in 0..<board.rows {
            var col = 0
            while col < board.cols - 2 {
                if let gem1 = board.gemAt(Position(row: row, col: col)),
                   let gem2 = board.gemAt(Position(row: row, col: col + 1)),
                   let gem3 = board.gemAt(Position(row: row, col: col + 2)),
                   gem1.type == gem2.type && gem2.type == gem3.type {
                    
                    matches.insert(Position(row: row, col: col))
                    matches.insert(Position(row: row, col: col + 1))
                    matches.insert(Position(row: row, col: col + 2))
                    
                    // 检查更长的匹配
                    var extraCol = col + 3
                    while extraCol < board.cols {
                        if let extraGem = board.gemAt(Position(row: row, col: extraCol)),
                           extraGem.type == gem1.type {
                            matches.insert(Position(row: row, col: extraCol))
                            extraCol += 1
                        } else {
                            break
                        }
                    }
                    col = extraCol
                } else {
                    col += 1
                }
            }
        }
        
        // 检查垂直匹配
        for col in 0..<board.cols {
            var row = 0
            while row < board.rows - 2 {
                if let gem1 = board.gemAt(Position(row: row, col: col)),
                   let gem2 = board.gemAt(Position(row: row + 1, col: col)),
                   let gem3 = board.gemAt(Position(row: row + 2, col: col)),
                   gem1.type == gem2.type && gem2.type == gem3.type {
                    
                    matches.insert(Position(row: row, col: col))
                    matches.insert(Position(row: row + 1, col: col))
                    matches.insert(Position(row: row + 2, col: col))
                    
                    // 检查更长的匹配
                    var extraRow = row + 3
                    while extraRow < board.rows {
                        if let extraGem = board.gemAt(Position(row: extraRow, col: col)),
                           extraGem.type == gem1.type {
                            matches.insert(Position(row: extraRow, col: col))
                            extraRow += 1
                        } else {
                            break
                        }
                    }
                    row = extraRow
                } else {
                    row += 1
                }
            }
        }
        
        return matches
    }
    
    static func removeMatches(from board: GameBoard, matches: Set<Position>) -> Int {
        var removedCount = 0
        for position in matches {
            board.setGem(nil, at: position)
            removedCount += 1
        }
        return removedCount
    }
    
    static func applyGravity(to board: GameBoard) {
        for col in 0..<board.cols {
            var writeRow = board.rows - 1
            
            // 从底部开始，将所有非空宝石下移
            for row in (0..<board.rows).reversed() {
                if let gem = board.gemAt(Position(row: row, col: col)) {
                    if writeRow != row {
                        let newPosition = Position(row: writeRow, col: col)
                        let newGem = Gem(type: gem.type, position: newPosition)
                        board.setGem(newGem, at: newPosition)
                        board.setGem(nil, at: Position(row: row, col: col))
                    }
                    writeRow -= 1
                }
            }
            
            // 在顶部填充新宝石
            if writeRow >= 0 {
                for row in 0...writeRow {
                    let position = Position(row: row, col: col)
                    let newGem = board.generateRandomGem(at: position)
                    board.setGem(newGem, at: position)
                }
            }
        }
    }
    
    static func canSwap(_ board: GameBoard, pos1: Position, pos2: Position) -> Bool {
        // 检查位置是否相邻
        let rowDiff = abs(pos1.row - pos2.row)
        let colDiff = abs(pos1.col - pos2.col)
        
        guard (rowDiff == 1 && colDiff == 0) || (rowDiff == 0 && colDiff == 1) else {
            return false
        }
        
        // 临时交换宝石
        let gem1 = board.gemAt(pos1)
        let gem2 = board.gemAt(pos2)
        
        if let gem1 = gem1, let gem2 = gem2 {
            let tempGem1 = Gem(type: gem2.type, position: pos1)
            let tempGem2 = Gem(type: gem1.type, position: pos2)
            
            board.setGem(tempGem1, at: pos1)
            board.setGem(tempGem2, at: pos2)
            
            // 检查是否形成匹配
            let wouldCreateMatch = !findMatches(in: board).isEmpty
            
            // 恢复原状
            board.setGem(gem1, at: pos1)
            board.setGem(gem2, at: pos2)
            
            return wouldCreateMatch
        }
        
        return false
    }
    
    static func swapGems(in board: GameBoard, pos1: Position, pos2: Position) {
        let gem1 = board.gemAt(pos1)
        let gem2 = board.gemAt(pos2)
        
        if let gem1 = gem1, let gem2 = gem2 {
            let newGem1 = Gem(type: gem2.type, position: pos1)
            let newGem2 = Gem(type: gem1.type, position: pos2)
            
            board.setGem(newGem1, at: pos1)
            board.setGem(newGem2, at: pos2)
        }
    }
    
    static func processMatches(on board: GameBoard) -> Int {
        let matches = findMatches(in: board)
        guard !matches.isEmpty else { return 0 }
        
        let removedCount = removeMatches(from: board, matches: matches)
        applyGravity(to: board)
        
        return removedCount
    }
}