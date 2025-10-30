//
//  match_3_gameApp.swift
//  match-3 game
//
//  Created by yangyang on 2025/10/30.
//

import SwiftUI

@main
struct match_3_gameApp: App {
    var body: some Scene {
        WindowGroup {
            SpriteKitContainer()
        }
    }
}

struct SpriteKitContainer: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> GameViewController {
        return GameViewController()
    }
    
    func updateUIViewController(_ uiViewController: GameViewController, context: Context) {
        // 更新视图控制器（如果需要）
    }
}
