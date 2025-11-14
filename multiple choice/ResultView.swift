import SwiftUI

struct ResultView: View {
    let score: Int
    let maxScore: Int
    let highScore: Int
    let historyScores: [Int]
    
    var restartAction: () -> Void
    var backToCover: () -> Void
    
    var body: some View {
        ZStack {
            Image("resultBG")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            Color.white.opacity(0.10).ignoresSafeArea()
            
            VStack(spacing: 24) {
                Text("作答完成 ")
                    .font(.system(size: 32, weight: .heavy, design: .rounded))
                    .foregroundStyle(.black.opacity(0.95))
                
                Text("本次分數：\(score) / \(maxScore)")
                    .font(.title3.weight(.semibold))
                
                Text("最高分：\(highScore)")
                    .font(.title3.weight(.semibold))
                
                VStack(alignment: .leading) {
                    Text("歷史分數：")
                        .font(.headline)
                    ForEach(historyScores.reversed(), id: \.self) { s in
                        Text("\(s)")
                    }
                }
                .padding()
                .background(Color.white.opacity(0.4))
                .cornerRadius(12)
                
                HStack(spacing: 12) {
                    Button {
                        backToCover()
                    } label: {
                        Text("回到封面")
                            .padding(.vertical, 12)
                            .padding(.horizontal, 22)
                            .background(.ultraThinMaterial)
                            .foregroundStyle(.black)
                            .clipShape(Capsule())
                            .overlay(Capsule().stroke(Color.white.opacity(0.6), lineWidth: 1))
                    }

                    Button {
                        restartAction()
                    } label: {
                        Text("再玩一次")
                            .padding(.vertical, 12)
                            .padding(.horizontal, 22)
                            .background(.ultraThinMaterial)
                            .foregroundStyle(.black)
                            .clipShape(Capsule())
                            .overlay(Capsule().stroke(Color.white.opacity(0.6), lineWidth: 1))
                    }
                }
            }
            .padding(.horizontal, 40)
        }
    }
}

