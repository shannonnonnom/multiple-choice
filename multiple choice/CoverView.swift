//
//  Cover.swift
//  multiple choice
//
//  Created by Zih Syuan Kuo on 2025/11/7.
//

import SwiftUI

struct CoverView: View {
    var startAction: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            Text("🚗 駕照安全選擇題")
                .font(.system(size: 36, weight: .heavy, design: .rounded))
                .foregroundStyle(.gray.opacity(0.9))
                .shadow(radius: 8)
            Text("共 10 題，隨機出題\n看看你能答對幾題！")
                .multilineTextAlignment(.center)
                .foregroundStyle(.gray.opacity(0.9))
            Button {
                startAction()
            } label: {
                Text("開始作答 ▶︎")
                    .font(.title3.weight(.bold))
                    .padding(.vertical, 14)
                    .padding(.horizontal, 28)
                    .background(.ultraThinMaterial)
                    .foregroundStyle(.black)
                    .clipShape(Capsule())
                    .overlay(Capsule().stroke(Color.white.opacity(0.6), lineWidth: 1))
            }
        }
        .padding(.horizontal, 60)
    }
}
