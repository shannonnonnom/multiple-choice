import SwiftUI
internal import Combine

class QuizViewModel: ObservableObject {
    @Published var questions: [CarQuestion] = []
    @Published var questionIndex: Int = 0
    @Published var score: Int = 0
    @Published var showAnswer: Bool = false
    @Published var selectedIndex: Int? = nil
    @Published var optionOrder: [Int] = []

    // 連續答對計數
    private var consecutiveCorrect = 0
    
    // 歷史分數
    @Published var historyScores: [Int] = []
    @Published var highScore: Int = 0

    init() {
        loadHighScore()
    }

    func startQuiz() {
        score = 0
        questionIndex = 0
        consecutiveCorrect = 0
        questions = Array(allCarQuestions.shuffled().prefix(10))
        prepareNextQuestion()
    }

    func prepareNextQuestion() {
        showAnswer = false
        selectedIndex = nil
        optionOrder = questions[questionIndex].options.indices.shuffled()
    }

    func selectAnswer(at idx: Int) -> Bool {
        guard !showAnswer else { return false }
        selectedIndex = idx
        let selectedText = questions[questionIndex].options[idx]
        let correct = selectedText == questions[questionIndex].answer
        
        if correct {
            consecutiveCorrect += 1
            if consecutiveCorrect >= 3 {
                score += 30
            } else {
                score += 10
            }
        } else {
            consecutiveCorrect = 0
            score -= 10
        }
        showAnswer = true
        return correct
    }

    func nextQuestion() {
        if questionIndex < questions.count - 1 {
            questionIndex += 1
            prepareNextQuestion()
        }
    }

    func borderColor(for idx: Int) -> Color {
        guard showAnswer else { return .blue }
        let text = questions[questionIndex].options[idx]
        if text == questions[questionIndex].answer { return .green }
        if idx == selectedIndex { return .red }
        return .gray
    }

    // MARK: - 分數歷史存取
    func saveScore() {
        historyScores.append(score)
        if score > highScore { highScore = score }
        UserDefaults.standard.set(historyScores, forKey: "historyScores")
        UserDefaults.standard.set(highScore, forKey: "highScore")
    }

    func loadHighScore() {
        if let savedHistory = UserDefaults.standard.array(forKey: "historyScores") as? [Int] {
            historyScores = savedHistory
        }
        highScore = UserDefaults.standard.integer(forKey: "highScore")
    }
}

