//
//  Result.swift
//  multiple choice
//
//  Created by Zih Syuan Kuo on 2025/11/7.
//

import SwiftUI

struct ResultView: View {
    var score: Int
    var maxScore: Int
    var restartAction: () -> Void
    var backToCover: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            Text("作答完成 🎉")
                .font(.system(size: 32, weight: .heavy, design: .rounded))
                .foregroundStyle(.black.opacity(0.95))
            Text("你的分數：\(score) / \(maxScore)")
                .font(.title3.weight(.semibold))
                .foregroundStyle(.black.opacity(0.95))
            HStack(spacing: 12) {
                Button("回到封面", action: backToCover)
                    .padding(.vertical, 12)
                    .padding(.horizontal, 22)
                    .background(.ultraThinMaterial)
                    .foregroundStyle(.black)
                    .clipShape(Capsule())
                    .overlay(Capsule().stroke(Color.white.opacity(0.6), lineWidth: 1))
                Button("再玩一次", action: restartAction)
                    .padding(.vertical, 12)
                    .padding(.horizontal, 22)
                    .background(.ultraThinMaterial)
                    .foregroundStyle(.black)
                    .clipShape(Capsule())
                    .overlay(Capsule().stroke(Color.white.opacity(0.6), lineWidth: 1))
            }
        }
        .padding(.horizontal, 60)
    }
}
