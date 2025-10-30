//
//  GameScene.swift
//  match-3 game
//
//  Created by yangyang on 2025/10/30.
//

import SpriteKit
import GameplayKit

class GameScene: SKScene {
    
    // 游戏板配置
    let rows = 8
    let cols = 8
    let gemSize: CGFloat = 50
    let gemSpacing: CGFloat = 5
    
    // 游戏状态
    var gameBoard: [[GemNode?]] = []
    var selectedGem: GemNode?
    var isAnimating = false
    var score = 0
    var moves = 30
    
    // UI元素
    var scoreLabel: SKLabelNode!
    var movesLabel: SKLabelNode!
    var gameOverLabel: SKLabelNode?
    var restartButton: SKSpriteNode?
    
    // 粒子效果
    var matchParticles: SKEmitterNode?
    
    // 指定初始化器
    override init(size: CGSize) {
        super.init(size: size)
        setupScene()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupScene()
    }
    
    override func didMove(to view: SKView) {
        super.didMove(to: view)
        print("GameScene didMove called with view: \(view.bounds)")
        setupUI()
        setupParticles()
        initializeBoard()
        print("GameScene setup completed")
    }
    
    func setupScene() {
        backgroundColor = .darkGray
        
        // 计算游戏板的起始位置（居中）
        let boardWidth = CGFloat(cols) * (gemSize + gemSpacing) - gemSpacing
        let boardHeight = CGFloat(rows) * (gemSize + gemSpacing) - gemSpacing
        let startX = -boardWidth / 2 + gemSize / 2
        let startY = -boardHeight / 2 + gemSize / 2
        
        print("Board size: \(boardWidth) x \(boardHeight)")
        print("Start position: (\(startX), \(startY))")
        
        // 存储起始位置供后续使用
        userData = ["startX": startX, "startY": startY]
    }
    
    func setupUI() {
        print("Setting up UI...")
        
        // 确保场景大小合适
        let sceneWidth = size.width
        let sceneHeight = size.height
        print("Scene size: \(sceneWidth) x \(sceneHeight)")
        
        // 分数标签
        scoreLabel = SKLabelNode(text: "分数: 0")
        scoreLabel.fontSize = 24
        scoreLabel.fontColor = .white
        scoreLabel.position = CGPoint(x: -sceneWidth/4, y: sceneHeight/2 - 50)
        addChild(scoreLabel)
        print("Added score label at: \(scoreLabel.position)")
        
        // 步数标签
        movesLabel = SKLabelNode(text: "剩余步数: 30")
        movesLabel.fontSize = 24
        movesLabel.fontColor = .white
        movesLabel.position = CGPoint(x: sceneWidth/4, y: sceneHeight/2 - 50)
        addChild(movesLabel)
        print("Added moves label at: \(movesLabel.position)")
        
        // 标题
        let titleLabel = SKLabelNode(text: "宝石消消乐")
        titleLabel.fontSize = 32
        titleLabel.fontColor = .yellow
        titleLabel.position = CGPoint(x: 0, y: sceneHeight/2 - 100)
        addChild(titleLabel)
        print("Added title label at: \(titleLabel.position)")
        
        print("UI setup completed")
    }
    
    func setupParticles() {
        // 创建匹配粒子效果
        matchParticles = SKEmitterNode(fileNamed: "MatchParticle.sks")
        if let particles = matchParticles {
            particles.isHidden = true
            addChild(particles)
        }
    }
    
    func initializeBoard() {
        print("Initializing game board...")
        gameBoard = Array(repeating: Array(repeating: nil, count: cols), count: rows)
        
        for row in 0..<rows {
            for col in 0..<cols {
                createGemAt(row: row, col: col, withAnimation: true)
            }
        }
        print("Game board initialized with \(rows * cols) gems")
    }
    
    func createGemAt(row: Int, col: Int, withAnimation: Bool = false) {
        let gemType = GemType.allCases.randomElement()!
        let gem = GemNode(type: gemType, row: row, col: col)
        
        let startX = userData?["startX"] as? CGFloat ?? 0
        let startY = userData?["startY"] as? CGFloat ?? 0
        
        let x = startX + CGFloat(col) * (gemSize + gemSpacing)
        let y = startY + CGFloat(row) * (gemSize + gemSpacing)
        
        gem.position = CGPoint(x: x, y: y + 400) // 从顶部开始
        gem.size = CGSize(width: gemSize, height: gemSize)
        
        gameBoard[row][col] = gem
        addChild(gem)
        print("Created gem at (\(row), \(col)) position: \(gem.position)")
        
        if withAnimation {
            // 下落动画
            let fallAction = SKAction.move(to: CGPoint(x: x, y: y), duration: 0.5)
            gem.run(fallAction)
        }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard !isAnimating else { return }
        
        if let touch = touches.first {
            let location = touch.location(in: self)
            
            // 检查是否点击了重新开始按钮
            if let button = restartButton, button.contains(location) {
                restartGame()
                return
            }
            
            // 查找被点击的宝石
            for row in 0..<rows {
                for col in 0..<cols {
                    if let gem = gameBoard[row][col], gem.contains(location) {
                        handleGemTapped(gem)
                        return
                    }
                }
            }
        }
    }
    
    func handleGemTapped(_ gem: GemNode) {
        if let selected = selectedGem {
            if selected == gem {
                // 取消选择
                selected.deselect()
                selectedGem = nil
            } else if isAdjacent(gem1: selected, gem2: gem) {
                // 尝试交换
                attemptSwap(gem1: selected, gem2: gem)
            } else {
                // 选择新的宝石
                selected.deselect()
                gem.select()
                selectedGem = gem
            }
        } else {
            // 选择宝石
            gem.select()
            selectedGem = gem
        }
    }
    
    func isAdjacent(gem1: GemNode, gem2: GemNode) -> Bool {
        let rowDiff = abs(gem1.row - gem2.row)
        let colDiff = abs(gem1.col - gem2.col)
        return (rowDiff == 1 && colDiff == 0) || (rowDiff == 0 && colDiff == 1)
    }
    
    func attemptSwap(gem1: GemNode, gem2: GemNode) {
        // 执行交换
        swapGems(gem1: gem1, gem2: gem2)
        
        // 检查是否形成匹配
        if hasMatches() {
            moves -= 1
            updateUI()
            processMatches()
        } else {
            // 交换回来
            swapGems(gem1: gem1, gem2: gem2)
        }
        
        gem1.deselect()
        gem2.deselect()
        selectedGem = nil
    }
    
    func swapGems(gem1: GemNode, gem2: GemNode) {
        // 播放交换音效
        SoundManager.shared.playSwapSound()
        
        // 交换位置数据
        let tempRow = gem1.row
        let tempCol = gem1.col
        gem1.row = gem2.row
        gem1.col = gem2.col
        gem2.row = tempRow
        gem2.col = tempCol
        
        // 交换游戏板中的引用
        gameBoard[gem1.row][gem1.col] = gem1
        gameBoard[gem2.row][gem2.col] = gem2
        
        // 动画交换
        let move1 = SKAction.move(to: gem2.position, duration: 0.3)
        let move2 = SKAction.move(to: gem1.position, duration: 0.3)
        
        gem1.run(move1)
        gem2.run(move2)
    }
    
    func safeGemAt(row: Int, col: Int) -> GemNode? {
        guard row >= 0 && row < rows && col >= 0 && col < cols else {
            return nil
        }
        return gameBoard[row][col]
    }
    
    func hasMatches() -> Bool {
        // 检查水平匹配
        for row in 0..<rows {
            var col = 0
            while col < cols - 2 {
                if let gem1 = safeGemAt(row: row, col: col),
                   let gem2 = safeGemAt(row: row, col: col + 1),
                   let gem3 = safeGemAt(row: row, col: col + 2),
                   gem1.type == gem2.type && gem2.type == gem3.type {
                    return true
                }
                col += 1
            }
        }
        
        // 检查垂直匹配
        for col in 0..<cols {
            var row = 0
            while row < rows - 2 {
                if let gem1 = safeGemAt(row: row, col: col),
                   let gem2 = safeGemAt(row: row + 1, col: col),
                   let gem3 = safeGemAt(row: row + 2, col: col),
                   gem1.type == gem2.type && gem2.type == gem3.type {
                    return true
                }
                row += 1
            }
        }
        
        return false
    }
    
    func processMatches() {
        isAnimating = true
        
        var matchedGems: [GemNode] = []
        
        // 查找匹配的宝石
        for row in 0..<rows {
            for col in 0..<cols {
                if let gem = gameBoard[row][col], isPartOfMatch(gem: gem) {
                    matchedGems.append(gem)
                }
            }
        }
        
        if !matchedGems.isEmpty {
            // 移除匹配的宝石
            removeGems(matchedGems)
            score += matchedGems.count * 10
            updateUI()
            
            // 延迟后应用重力
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.applyGravity()
            }
        } else {
            isAnimating = false
            checkGameOver()
        }
    }
    
    func isPartOfMatch(gem: GemNode) -> Bool {
        let row = gem.row
        let col = gem.col
        let type = gem.type
        
        // 边界检查
        guard row >= 0 && row < rows && col >= 0 && col < cols else {
            print("Warning: Invalid gem position in isPartOfMatch: (\(row), \(col))")
            return false
        }
        
        // 检查水平匹配
        var horizontalCount = 1
        // 向左检查
        var c = col - 1
        while c >= 0 && c < cols {
            if let otherGem = safeGemAt(row: row, col: c), otherGem.type == type {
                horizontalCount += 1
                c -= 1
            } else {
                break
            }
        }
        // 向右检查
        c = col + 1
        while c >= 0 && c < cols {
            if let otherGem = safeGemAt(row: row, col: c), otherGem.type == type {
                horizontalCount += 1
                c += 1
            } else {
                break
            }
        }
        
        // 检查垂直匹配
        var verticalCount = 1
        // 向上检查
        var r = row - 1
        while r >= 0 && r < rows {
            if let otherGem = safeGemAt(row: r, col: col), otherGem.type == type {
                verticalCount += 1
                r -= 1
            } else {
                break
            }
        }
        // 向下检查
        r = row + 1
        while r >= 0 && r < rows {
            if let otherGem = safeGemAt(row: r, col: col), otherGem.type == type {
                verticalCount += 1
                r += 1
            } else {
                break
            }
        }
        
        return horizontalCount >= 3 || verticalCount >= 3
    }
    
    func removeGems(_ gems: [GemNode]) {
        print("Removing \(gems.count) gems")
        // 播放匹配音效
        SoundManager.shared.playMatchSound()
        
        for gem in gems {
            // 边界检查
            guard gem.row >= 0 && gem.row < rows && gem.col >= 0 && gem.col < cols else {
                print("Warning: Invalid gem position in removeGems: (\(gem.row), \(gem.col))")
                continue
            }
            
            // 粒子效果
            if let particles = matchParticles?.copy() as? SKEmitterNode {
                particles.position = gem.position
                particles.isHidden = false
                addChild(particles)
                
                // 粒子动画完成后移除
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    particles.removeFromParent()
                }
            }
            
            // 缩放消失动画
            let scaleAction = SKAction.scale(to: 0, duration: 0.3)
            let fadeAction = SKAction.fadeOut(withDuration: 0.3)
            let groupAction = SKAction.group([scaleAction, fadeAction])
            
            gem.run(groupAction) {
                // 再次检查边界
                if gem.row >= 0 && gem.row < self.rows && gem.col >= 0 && gem.col < self.cols {
                    self.gameBoard[gem.row][gem.col] = nil
                }
                gem.removeFromParent()
            }
        }
    }
    
    func applyGravity() {
        print("Applying gravity...")
        // 播放下落音效
        SoundManager.shared.playFallSound()
        
        for col in 0..<cols {
            var writeRow = rows - 1
            print("Processing column \(col), initial writeRow: \(writeRow)")
            
            // 从底部开始，将所有非空宝石下移
            for row in (0..<rows).reversed() {
                if let gem = gameBoard[row][col] {
                    print("Found gem at (\(row), \(col)), moving to writeRow: \(writeRow)")
                    if writeRow != row {
                        // 移动宝石到新位置
                        gem.row = writeRow
                        gameBoard[writeRow][col] = gem
                        gameBoard[row][col] = nil
                        
                        let startX = userData?["startX"] as? CGFloat ?? 0
                        let newX = startX + CGFloat(col) * (gemSize + gemSpacing)
                        let newY = (userData?["startY"] as? CGFloat ?? 0) + CGFloat(writeRow) * (gemSize + gemSpacing)
                        
                        print("Moving gem to new position: (\(newX), \(newY))")
                        let moveAction = SKAction.move(to: CGPoint(x: newX, y: newY), duration: 0.3)
                        gem.run(moveAction)
                    }
                    writeRow -= 1
                    print("Updated writeRow: \(writeRow)")
                }
            }
            
            print("Final writeRow for column \(col): \(writeRow)")
            // 在顶部填充新宝石
            if writeRow >= 0 {
                print("Creating new gems for column \(col) from row 0 to \(writeRow)")
                for row in 0...writeRow {
                    createGemAt(row: row, col: col, withAnimation: true)
                }
            } else {
                print("No new gems needed for column \(col)")
            }
        }
        
        print("Gravity application completed")
        // 延迟后检查新的匹配
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            self.isAnimating = false
            if self.hasMatches() {
                self.processMatches()
            } else {
                self.checkGameOver()
            }
        }
    }
    
    func updateUI() {
        scoreLabel.text = "分数: \(score)"
        movesLabel.text = "剩余步数: \(moves)"
        
        if moves <= 5 {
            movesLabel.fontColor = .red
        }
    }
    
    func checkGameOver() {
        if moves <= 0 {
            showGameOver()
        }
    }
    
    func showGameOver() {
        // 播放游戏结束音效
        SoundManager.shared.playGameOverSound()
        
        // 游戏结束标签
        gameOverLabel = SKLabelNode(text: "游戏结束！\n最终分数: \(score)")
        gameOverLabel?.fontSize = 36
        gameOverLabel?.fontColor = .red
        gameOverLabel?.position = CGPoint(x: 0, y: 100)
        if let label = gameOverLabel {
            addChild(label)
        }
        
        // 重新开始按钮
        restartButton = SKSpriteNode(color: .green, size: CGSize(width: 200, height: 60))
        restartButton?.position = CGPoint(x: 0, y: 0)
        
        let buttonLabel = SKLabelNode(text: "重新开始")
        buttonLabel.fontSize = 24
        buttonLabel.fontColor = .white
        buttonLabel.position = CGPoint(x: 0, y: -10)
        
        if let button = restartButton {
            button.addChild(buttonLabel)
            addChild(button)
        }
    }
    
    func restartGame() {
        // 清除所有节点
        removeAllChildren()
        
        // 重置游戏状态
        score = 0
        moves = 30
        isAnimating = false
        selectedGem = nil
        gameBoard = Array(repeating: Array(repeating: nil, count: cols), count: rows)
        
        // 重新设置游戏
        setupScene()
        setupUI()
        setupParticles()
        initializeBoard()
    }
}