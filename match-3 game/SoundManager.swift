//
//  SoundManager.swift
//  match-3 game
//
//  Created by yangyang on 2025/10/30.
//

import AVFoundation

class SoundManager {
    static let shared = SoundManager()
    
    private var matchSound: AVAudioPlayer?
    private var swapSound: AVAudioPlayer?
    private var fallSound: AVAudioPlayer?
    private var gameOverSound: AVAudioPlayer?
    
    private init() {
        setupSounds()
    }
    
    private func setupSounds() {
        // 匹配音效
        if let path = Bundle.main.path(forResource: "match", ofType: "wav") {
            do {
                matchSound = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))
                matchSound?.prepareToPlay()
            } catch {
                print("无法加载匹配音效: \(error)")
            }
        }
        
        // 交换音效
        if let path = Bundle.main.path(forResource: "swap", ofType: "wav") {
            do {
                swapSound = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))
                swapSound?.prepareToPlay()
            } catch {
                print("无法加载交换音效: \(error)")
            }
        }
        
        // 下落音效
        if let path = Bundle.main.path(forResource: "fall", ofType: "wav") {
            do {
                fallSound = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))
                fallSound?.prepareToPlay()
            } catch {
                print("无法加载下落音效: \(error)")
            }
        }
        
        // 游戏结束音效
        if let path = Bundle.main.path(forResource: "gameover", ofType: "wav") {
            do {
                gameOverSound = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))
                gameOverSound?.prepareToPlay()
            } catch {
                print("无法加载游戏结束音效: \(error)")
            }
        }
    }
    
    func playMatchSound() {
        matchSound?.currentTime = 0
        matchSound?.play()
    }
    
    func playSwapSound() {
        swapSound?.currentTime = 0
        swapSound?.play()
    }
    
    func playFallSound() {
        fallSound?.currentTime = 0
        fallSound?.play()
    }
    
    func playGameOverSound() {
        gameOverSound?.currentTime = 0
        gameOverSound?.play()
    }
}