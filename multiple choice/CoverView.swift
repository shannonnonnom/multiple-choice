import SwiftUI

struct CoverView: View {
    var startAction: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            Image("cover")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            Text("駕照安全選擇題")
                .font(.system(size: 36, weight: .heavy, design: .rounded))
            Text("共 10 題，看看你能答對幾題！")
                .multilineTextAlignment(.center)
                .foregroundStyle(.gray.opacity(0.9))
            Button {
                startAction()
            } label: {
                Text("開始作答 ")
                    .font(.title3.weight(.bold))
                    .padding(.vertical, 14)
                    .padding(.horizontal, 28)
                    .background(.ultraThinMaterial)
                    .foregroundStyle(.black)
                    .clipShape(Capsule())
                    .overlay(Capsule().stroke(Color.gray.opacity(0.6), lineWidth: 1))
            
                    
            }
        }
        .padding(.horizontal, 60)
    }
}

