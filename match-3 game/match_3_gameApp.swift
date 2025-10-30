//
//  match_3_gameApp.swift
//  match-3 game
//
//  Created by yangyang on 2025/10/30.
//

import SwiftUI

@main
struct match_3_gameApp: App {
    @State private var useSwiftUI = false  // 切换使用SwiftUI还是SpriteKit
    
    var body: some Scene {
        WindowGroup {
            VStack {
                // 切换按钮
                HStack {
                    Text("游戏引擎:")
                    Button(useSwiftUI ? "SwiftUI版本" : "SpriteKit版本") {
                        useSwiftUI.toggle()
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
                
                if useSwiftUI {
                    // SwiftUI版本（稳定）
                    SwiftUIGameView()
                } else {
                    // SpriteKit版本（专业游戏效果）
                    SpriteKitContainer()
                }
            }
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
