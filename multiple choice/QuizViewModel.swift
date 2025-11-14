import SwiftUI

struct QuizView: View {
    @ObservedObject var vm: QuizViewModel
    var finishAction: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            Text("題目 \(vm.questionIndex+1)/\(vm.questions.count)")
                .font(.title2).bold()
                .foregroundStyle(Color(red: 0.39, green: 0.13, blue: 0.0))
            Text(vm.questions[vm.questionIndex].text)
                .font(.title3)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
                .foregroundStyle(Color(red: 0/255, green: 90/255, blue: 181/255))
            
            VStack(spacing: 12) {
                ForEach(vm.optionOrder, id: \.self) { idx in
                    let text = vm.questions[vm.questionIndex].options[idx]
                    Button {
                        vm.selectAnswer(at: idx)
                    } label: {
                        HStack {
                            Text(text).foregroundColor(.black)
                            Spacer()
                            if vm.showAnswer {
                                if text == vm.questions[vm.questionIndex].answer {
                                    Image(systemName: "checkmark.circle.fill").foregroundColor(.green)
                                } else if idx == vm.selectedIndex {
                                    Image(systemName: "xmark.circle.fill").foregroundColor(.red)
                                }
                            }
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.white.opacity(0.55))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(vm.borderColor(for: idx), lineWidth: 2)
                        )
                    }
                    .disabled(vm.showAnswer)
                }
            }
            .padding(.horizontal, 60)
            
            Text("分數：\(vm.score)").font(.title3)
            
            if vm.showAnswer {
                if vm.questionIndex < vm.questions.count - 1 {
                    Button("下一題 ➜") { vm.nextQuestion() }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .buttonStyle(.borderedProminent)
                        .tint(.white.opacity(0.9))
                        .foregroundColor(.black)
                        .padding(.horizontal, 60)
                } else {
                    Button("作答結束 ✅", action: finishAction)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .buttonStyle(.borderedProminent)
                        .tint(.white.opacity(0.9))
                        .foregroundColor(.black)
                        .padding(.horizontal, 60)
                }
            }
        }.padding(.vertical)
    }
}

