//
//  GemView.swift
//  match-3 game
//
//  Created by yangyang on 2025/10/30.
//

import SwiftUI

struct GemView: View {
    let gem: Gem
    let isSelected: Bool
    let isMatched: Bool
    let size: CGFloat
    
    var body: some View {
        Image(systemName: gem.type.systemImage)
            .resizable()
            .scaledToFit()
            .frame(width: size, height: size)
            .foregroundColor(colorForGemType(gem.type))
            .background(
                Circle()
                    .fill(colorForGemType(gem.type).opacity(0.2))
                    .frame(width: size * 0.9, height: size * 0.9)
            )
            .overlay(
                Circle()
                    .stroke(isSelected ? Color.white : Color.clear, lineWidth: 3)
                    .frame(width: size * 0.95, height: size * 0.95)
            )
            .matchedGemEffect(isMatched: isMatched)
            .scaleEffect(isSelected ? 1.1 : 1.0)
            .animation(.easeInOut(duration: 0.2), value: isSelected)
    }
    
    private func colorForGemType(_ type: GemType) -> Color {
        switch type {
        case .red: return .red
        case .blue: return .blue
        case .green: return .green
        case .yellow: return .yellow
        case .purple: return .purple
        case .orange: return .orange
        }
    }
}