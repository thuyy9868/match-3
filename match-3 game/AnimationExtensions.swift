//
//  AnimationExtensions.swift
//  match-3 game
//
//  Created by yangyang on 2025/10/30.
//

import SwiftUI

extension View {
    func gemAnimation(isMatched: Bool) -> some View {
        self
            .scaleEffect(isMatched ? 1.2 : 1.0)
            .opacity(isMatched ? 0.8 : 1.0)
            .animation(.easeInOut(duration: 0.3), value: isMatched)
    }
    
    func fallingAnimation(offset: CGFloat) -> some View {
        self
            .offset(y: offset)
            .animation(.spring(response: 0.5, dampingFraction: 0.6, blendDuration: 0), value: offset)
    }
}

struct MatchedGemEffect: ViewModifier {
    let isMatched: Bool
    
    func body(content: Content) -> some View {
        content
            .overlay(
                Circle()
                    .stroke(Color.white, lineWidth: isMatched ? 3 : 0)
                    .scaleEffect(isMatched ? 1.2 : 1.0)
                    .opacity(isMatched ? 1.0 : 0.0)
                    .animation(.easeInOut(duration: 0.2), value: isMatched)
            )
            .scaleEffect(isMatched ? 1.1 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isMatched)
    }
}

extension View {
    func matchedGemEffect(isMatched: Bool) -> some View {
        modifier(MatchedGemEffect(isMatched: isMatched))
    }
}