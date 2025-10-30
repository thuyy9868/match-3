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

    override func loadView() {
        // 创建SKView作为根视图
        let bounds = UIScreen.main.bounds
        let skView = SKView(frame: bounds)
        skView.backgroundColor = .darkGray
        self.view = skView
        print("SKView created with frame: \(skView.bounds)")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("GameViewController viewDidLoad called")
        
        guard let skView = self.view as? SKView else {
            print("ERROR: View is not SKView")
            return
        }
        
        print("SKView bounds: \(skView.bounds)")
        
        // 创建游戏场景
        let sceneSize = skView.bounds.size
        print("Creating GameScene with size: \(sceneSize)")
        let scene = GameScene(size: sceneSize)
        scene.scaleMode = .aspectFill
        
        // 显示调试信息
        skView.showsFPS = true
        skView.showsNodeCount = true
        skView.showsPhysics = false
        
        // 抗锯齿
        skView.ignoresSiblingOrder = true
        
        // 呈现场景
        print("Presenting scene...")
        skView.presentScene(scene)
        print("Scene presented successfully")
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