import SwiftUI

struct QuizView: View {
    @ObservedObject var vm: QuizViewModel
    var finishAction: () -> Void

    @State private var showAlert = false
    @State private var alertMessage = ""

    var body: some View {
        VStack(spacing: 20) {
            Text("題目 \(vm.questionIndex + 1)/\(vm.questions.count)")
                .font(.title2).bold()
            
            Text(vm.questions[vm.questionIndex].text)
                .font(.title3)
                .multilineTextAlignment(.center)
            
            VStack(spacing: 12) {
                ForEach(vm.optionOrder, id: \.self) { idx in
                    let optionText = vm.questions[vm.questionIndex].options[idx]
                    Button {
                        let correct = vm.selectAnswer(at: idx)
                        alertMessage = correct ? "答對了！" : "答錯了！正確答案是：\(vm.questions[vm.questionIndex].answer)"
                        showAlert = true
                    } label: {
                        Text(optionText)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white.opacity(0.6))
                            .overlay(RoundedRectangle(cornerRadius: 12)
                                        .stroke(vm.borderColor(for: idx), lineWidth: 2))
                    }
                    .disabled(vm.showAnswer)
                }
            }
            .padding(.horizontal, 40)
            
            Spacer()
            
            if vm.showAnswer {
                Button(vm.questionIndex < vm.questions.count - 1 ? "下一題 ➜" : "作答結束 ") {
                    if vm.questionIndex < vm.questions.count - 1 {
                        vm.nextQuestion()
                    } else {
                        vm.saveScore()
                        finishAction()
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.blue.opacity(0.8))
                .foregroundColor(.white)
                .cornerRadius(12)
                .padding(.horizontal, 40)
            }
        }
        .padding(.vertical)
        // 使用 SwiftUI 內建 alert
        .alert(isPresented: $showAlert) {
            Alert(title: Text(alertMessage),
                  dismissButton: .default(Text("OK")))
        }
    }
}
