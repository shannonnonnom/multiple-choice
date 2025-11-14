import SwiftUI

struct ContentView: View {
    @StateObject private var vm = QuizViewModel()
    @State private var stage: Stage = .cover

    enum Stage { case cover, quiz, result }

    var body: some View {
        ZStack {
            switch stage {
            case .cover:
                CoverView {
                    vm.startQuiz()
                    stage = .quiz
                }
            case .quiz:
                QuizView(vm: vm) {
                    stage = .result
                }
            case .result:
                ResultView(score: vm.score,
                           maxScore: vm.questions.count * 10,
                           highScore: vm.highScore,
                           historyScores: vm.historyScores,
                           restartAction: {
                               vm.startQuiz()
                               stage = .quiz
                           },
                           backToCover: {
                               stage = .cover
                           })
            }
        }
    }
}

#Preview {
    ContentView()
}

