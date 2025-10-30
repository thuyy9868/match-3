# 宝石消消乐 - iOS游戏

一个使用SwiftUI开发的iOS消消乐游戏。

## 功能特点

- 🎮 经典的三消游戏玩法
- 💎 6种不同颜色的宝石
- 🎯 30步挑战模式
- ✨ 流畅的动画效果
- 🎨 精美的界面设计
- 📱 适配iPhone和iPad

## 游戏规则

1. 点击相邻的两个宝石进行交换
2. 形成3个或更多相同颜色的连线即可消除
3. 每消除一个宝石获得10分
4. 连锁消除可获得更多分数
5. 在30步内获得尽可能高的分数

## 技术实现

- **SwiftUI**: 现代化的UI框架
- **Combine**: 响应式编程
- **MVVM架构**: 清晰的数据流
- **动画效果**: 流畅的游戏体验

## 文件结构

```
match-3 game/
├── match-3 game/
│   ├── ContentView.swift          # 主界面
│   ├── GameModels.swift           # 数据模型
│   ├── GameEngine.swift           # 游戏逻辑
│   ├── GameBoardView.swift        # 游戏板视图
│   ├── GemView.swift              # 宝石视图
│   ├── GameHUDView.swift          # 游戏界面
│   ├── AnimationExtensions.swift  # 动画扩展
│   └── match_3_gameApp.swift    # 应用入口
└── Assets.xcassets/               # 资源文件
```

## 运行方法

1. 在Xcode中打开项目
2. 选择目标设备（iPhone或iPad模拟器）
3. 点击运行按钮

## 游戏截图

游戏界面包含：
- 8x8的游戏板
- 分数显示
- 剩余步数显示
- 游戏结束界面

## 未来改进

- 添加音效
- 增加道具系统
- 添加关卡模式
- 排行榜功能
- 更多动画效果

## 开发环境

- Xcode 15.0+
- iOS 17.0+
- Swift 5.9+

享受游戏吧！🎉