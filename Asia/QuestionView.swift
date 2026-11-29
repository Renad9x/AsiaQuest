//
//  QuestionView.swift
//  Asia
//
//  Created by Renad on 08/06/1448 AH.
// صفحة الاسلة



import SwiftUI

struct QuestionView: View {

    let country: Country
    let questions: [QuizQuestion]
    let questionIndex: Int
    @Environment(\.dismiss) private var dismiss
    var onNextQuestion: (Bool) -> Void = { _ in }

    @State private var selectedAnswer: String? = nil
    @State private var showWrongMessage = false

    // MARK: - Random Answers

    @State private var shuffledOptions: [String] = []

    // MARK: - Questions

    private var currentQuestion: QuizQuestion? {

        guard questions.indices.contains(questionIndex) else {
            return nil
        }

        return questions[questionIndex]
    }

    private let letters = ["A", "B", "C", "D"]

    // MARK: - Body

    var body: some View {

        ZStack {

            Color("BG")
                .ignoresSafeArea()

            if let question = currentQuestion {

                ScrollView(showsIndicators: false) {

                    VStack(alignment: .leading, spacing: 20) {

                        // Header

                        HStack {

                            Button {
                                dismiss()
                            } label: {
                                Image(systemName: "arrow.left")
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundStyle(Color("DarkRed"))
                                    .frame(width: 40, height: 40)
                                    .background(.white, in: Circle())
                            }

                            Text("Step Through Culture")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundStyle(Color("DarkRed"))

                            Spacer()

                            Text("\(questionIndex + 1) OF \(questions.count)")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundStyle(Color("DarkRed"))
                        }
                        .frame(minHeight: 48, alignment: .leading)
                        .padding(.horizontal, 2)
                        // Progress

                        ProgressView(
                            value: Double(questionIndex + 1),
                            total: Double(max(questions.count, 1))
                        )
                        .tint(Color("DarkRed"))

                        // Country Image

                        ZStack(alignment: .bottomLeading) {

                            Image(country.imageName)
                                .resizable()
                                .scaledToFill()
                                .frame(height: 210)
                                .frame(maxWidth: .infinity)
                                .clipped()

                            LinearGradient(
                                colors: [.clear, .black.opacity(0.65)],
                                startPoint: .center,
                                endPoint: .bottom
                            )

                            Text("\(country.flag) \(country.name)")
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundStyle(.white)
                                .padding(16)
                        }
                        .frame(height: 210)
                        .clipShape(RoundedRectangle(cornerRadius: 18))

                        // Question

                        VStack(alignment: .leading, spacing: 10) {

                            Text("TEST YOUR KNOWLEDGE")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundStyle(Color("DarkRed"))

                            Text(question.question)
                                .font(.system(size: 23, weight: .bold))
                                .foregroundStyle(.primary)
                        }

                        // Answer Options

                        VStack(spacing: 12) {

                            ForEach(
                                Array(shuffledOptions.enumerated()),
                                id: \.offset
                            ) { index, option in

                                answerOption(
                                    title: option,
                                    letter: index < letters.count
                                        ? letters[index]
                                        : "\(index + 1)"
                                )
                            }
                        }

                        // Wrong Answer Message

                        if showWrongMessage {

                            HStack(spacing: 8) {

                                Image(systemName: "xmark.circle.fill")

                                Text("Not quite! Try again.")
                                    .fontWeight(.semibold)
                            }
                            .foregroundStyle(.red)
                            .padding(12)
                            .frame(maxWidth: .infinity)
                            .background(
                                Color.red.opacity(0.08),
                                in: RoundedRectangle(cornerRadius: 12)
                            )
                        }

                        // Submit Button

                        Button {

                            checkAnswer()

                        } label: {

                            Text("Submit Answer")
                                .fontWeight(.bold)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(
                                    Color("DarkRed"),
                                    in: Capsule()
                                )
                        }
                        .disabled(selectedAnswer == nil)
                        .opacity(selectedAnswer == nil ? 0.5 : 1)
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 12)
                    .padding(.bottom, 20)
                }

            } else {

                ContentUnavailableView(
                    "No Questions Available",
                    systemImage: "questionmark.circle",
                    description: Text(
                        "There are no questions for \(country.name) yet."
                    )
                )
            }
        }
        .onAppear {

            if let question = currentQuestion {
                shuffledOptions = question.options.shuffled()
            }
        }
    }

    // MARK: - Answer Option

    private func answerOption(
        title: String,
        letter: String
    ) -> some View {

        Button {

            selectedAnswer = title
            showWrongMessage = false

        } label: {

            HStack(spacing: 12) {

                Text(letter)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.secondary)
                    .frame(width: 38, height: 38)
                    .background(
                        Color.gray.opacity(0.1),
                        in: RoundedRectangle(cornerRadius: 10)
                    )

                Text(title)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(.primary)

                Spacer()

                Image(
                    systemName: selectedAnswer == title
                        ? "largecircle.fill.circle"
                        : "circle"
                )
                .font(.system(size: 22))
                .foregroundStyle(Color("DarkRed"))
            }
            .padding(12)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay {

                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        selectedAnswer == title
                            ? Color("DarkRed")
                            : Color.gray.opacity(0.2),
                        lineWidth: selectedAnswer == title ? 2 : 1
                    )
            }
        }
        .buttonStyle(.plain)
    }

    // MARK: - Check Answer

    private func checkAnswer() {

        guard let question = currentQuestion,
              let answer = selectedAnswer else {
            return
        }

        if answer == question.correctAnswer {

            onNextQuestion(true)

        } else {

            showWrongMessage = true
        }
    }
}

#Preview {

    NavigationStack {

        QuestionView(
            country: countries[0],
            questions: questionBank[countries[0].name] ?? [],
            questionIndex: 0
        )
    }
}
