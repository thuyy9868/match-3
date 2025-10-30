//
//  GemNode.swift
//  match-3 game
//
//  Created by yangyang on 2025/10/30.
//

import SpriteKit

// 使用SpriteKit的GemType，移除重复的枚举定义

class GemNode: SKSpriteNode {
    let type: GemType
    var row: Int
    var col: Int
    var isSelected = false
    
    init(type: GemType, row: Int, col: Int) {
        self.type = type
        self.row = row
        self.col = col
        
        // 创建宝石纹理
        let texture = GemNode.createGemTexture(type: type)
        super.init(texture: texture, color: .clear, size: CGSize(width: 50, height: 50))
        
        setupPhysics()
        setupVisualEffects()
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    static func createGemTexture(type: GemType) -> SKTexture {
        let size = CGSize(width: 50, height: 50)
        
        UIGraphicsBeginImageContextWithOptions(size, false, 0)
        defer { UIGraphicsEndImageContext() }
        
        guard let context = UIGraphicsGetCurrentContext() else {
            return SKTexture(image: UIImage())
        }
        
        // 绘制宝石形状
        let rect = CGRect(x: 5, y: 5, width: 40, height: 40)
        let path = UIBezierPath(roundedRect: rect, cornerRadius: 10)
        
        // 渐变效果
        let colors = [type.uiColor.cgColor, type.uiColor.withAlphaComponent(0.6).cgColor]
        let colorSpace = CGColorSpaceCreateDeviceRGB()
        let gradient = CGGradient(colorsSpace: colorSpace, colors: colors as CFArray, locations: [0, 1])!
        
        context.saveGState()
        path.addClip()
        context.drawLinearGradient(gradient,
                                 start: CGPoint(x: 0, y: 0),
                                 end: CGPoint(x: 0, y: size.height),
                                 options: [])
        context.restoreGState()
        
        // 边框
        path.lineWidth = 2
        UIColor.white.setStroke()
        path.stroke()
        
        // 高光效果
        let highlightPath = UIBezierPath(ovalIn: CGRect(x: 15, y: 15, width: 10, height: 10))
        UIColor.white.withAlphaComponent(0.8).setFill()
        highlightPath.fill()
        
        let image = UIGraphicsGetImageFromCurrentImageContext()!
        return SKTexture(image: image)
    }
    
    func setupPhysics() {
        // 设置物理属性（用于碰撞检测）
        physicsBody = SKPhysicsBody(rectangleOf: size)
        physicsBody?.isDynamic = false
        physicsBody?.categoryBitMask = 1
        physicsBody?.contactTestBitMask = 0
        physicsBody?.collisionBitMask = 0
    }
    
    func setupVisualEffects() {
        // 添加发光效果
        let glow = SKEffectNode()
        glow.shouldRasterize = true
        
        let glowSprite = SKSpriteNode(texture: texture)
        glowSprite.size = CGSize(width: size.width * 1.2, height: size.height * 1.2)
        glowSprite.alpha = 0.3
        glow.addChild(glowSprite)
        
        glow.isHidden = true
        addChild(glow)
        
        // 存储发光效果引用
        userData = ["glow": glow]
    }
    
    func select() {
        isSelected = true
        
        // 缩放动画
        let scaleUp = SKAction.scale(to: 1.2, duration: 0.2)
        run(scaleUp)
        
        // 发光效果
        if let glow = userData?["glow"] as? SKEffectNode {
            glow.isHidden = false
            let pulse = SKAction.sequence([
                SKAction.fadeAlpha(to: 0.6, duration: 0.3),
                SKAction.fadeAlpha(to: 0.3, duration: 0.3)
            ])
            glow.run(SKAction.repeatForever(pulse))
        }
        
        // 旋转动画
        let rotate = SKAction.rotate(byAngle: .pi * 0.1, duration: 0.2)
        run(rotate)
    }
    
    func deselect() {
        isSelected = false
        
        // 恢复缩放
        let scaleDown = SKAction.scale(to: 1.0, duration: 0.2)
        run(scaleDown)
        
        // 隐藏发光效果
        if let glow = userData?["glow"] as? SKEffectNode {
            glow.isHidden = true
            glow.removeAllActions()
        }
        
        // 恢复旋转
        let rotateBack = SKAction.rotate(toAngle: 0, duration: 0.2)
        run(rotateBack)
    }
    
    func animateMatch() {
        // 匹配时的特殊动画
        let sparkle = SKAction.sequence([
            SKAction.scale(to: 1.5, duration: 0.2),
            SKAction.scale(to: 0, duration: 0.3)
        ])
        
        let fadeOut = SKAction.fadeOut(withDuration: 0.3)
        let group = SKAction.group([sparkle, fadeOut])
        
        run(group)
    }
    
    func animateFall(to position: CGPoint, duration: TimeInterval = 0.5) {
        // 下落动画
        let moveAction = SKAction.move(to: position, duration: duration)
        moveAction.timingMode = .easeOut
        
        // 添加轻微的弹跳效果
        let bounce = SKAction.sequence([
            SKAction.scale(to: 1.1, duration: duration * 0.3),
            SKAction.scale(to: 0.9, duration: duration * 0.2),
            SKAction.scale(to: 1.0, duration: duration * 0.5)
        ])
        
        let group = SKAction.group([moveAction, bounce])
        run(group)
    }
    
    override func contains(_ point: CGPoint) -> Bool {
        return frame.contains(point)
    }
}