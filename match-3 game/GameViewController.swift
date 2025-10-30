//
//  GameViewController.swift
//  match-3 game
//
//  Created by yangyang on 2025/10/30.
//

import UIKit
import SpriteKit
import GameplayKit

class GameViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let view = self.view as? SKView {
            // 加载游戏场景
            if let scene = GameScene(fileNamed: "GameScene") {
                // 设置场景大小为视图大小
                scene.size = view.bounds.size
                scene.scaleMode = .aspectFill
                
                // 显示FPS和节点数（调试用）
                view.showsFPS = true
                view.showsNodeCount = true
                view.showsPhysics = false
                
                // 抗锯齿
                view.ignoresSiblingOrder = true
                
                // 呈现场景
                view.presentScene(scene)
            }
        }
    }

    override var shouldAutorotate: Bool {
        return true
    }

    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        if UIDevice.current.userInterfaceIdiom == .phone {
            return .allButUpsideDown
        } else {
            return .all
        }
    }

    override var prefersStatusBarHidden: Bool {
        return true
    }
}