//
//  QuestFlowView.swift
//  Asia
//
//  Created by Renad on 08/06/1448 AH.
//
import SwiftUI

struct QuestFlowView: View {

    // MARK: - Country

    let country: Country

    @ObservedObject var progressStore: QuestProgressStore

    var onGoToProfile: () -> Void = {}
    var onSelectQuest: (Country) -> Void = { _ in }

    var autoResume: Bool = false
    var onAutoResumeHandled: () -> Void = {}


    // MARK: - Quest States

    @State private var selectedQuestions: [QuizQuestion]
    @State private var questionIndex: Int
    @State private var points: Int
    @State private var isQuestCompleted: Bool

    @State private var showQuestion = false
    @State private var showCompletion = false


    // MARK: - App Storage

    @AppStorage("totalPoints")
    private var totalPoints = 0

    @AppStorage("earnedCountryStamps")
    private var earnedCountryStamps = ""


    // MARK: - Initializer

    init(
        country: Country,
        progressStore: QuestProgressStore,
        onGoToProfile: @escaping () -> Void = {},
        onSelectQuest: @escaping (Country) -> Void = { _ in },
        autoResume: Bool = false,
        onAutoResumeHandled: @escaping () -> Void = {}
    ) {
        self.country = country
        self.progressStore = progressStore
        self.onGoToProfile = onGoToProfile
        self.onSelectQuest = onSelectQuest
        self.autoResume = autoResume
        self.onAutoResumeHandled = onAutoResumeHandled

        let savedProgress = progressStore.progress(for: country.name)
        let newProgress = savedProgress ?? QuestProgress.createNew(for: country)

        let restoredQuestions = newProgress.questions(for: country)

        _selectedQuestions = State(
            initialValue: restoredQuestions.isEmpty
                ? QuestProgress.createNew(for: country).questions(for: country)
                : restoredQuestions
        )

        _questionIndex = State(
            initialValue: newProgress.questionIndex
        )

        _points = State(
            initialValue: newProgress.points
        )

        _isQuestCompleted = State(
            initialValue: newProgress.isCompleted
        )
    }


    // MARK: - Computed Properties

    private var stampName: String {
        "stamp_\(country.imageName)"
    }

    private var hasStartedQuest: Bool {
        progressStore.progress(for: country.name)?.isStarted ?? false
    }

    private var totalQuestions: Int {
        selectedQuestions.count
    }

    private var isLastQuestion: Bool {
        questionIndex >= totalQuestions - 1
    }


    // MARK: - Body

    var body: some View {

        NavigationStack {

            if showCompletion {

                QuestCompletedView(
                    country: country,
                    points: points,
                    stampName: stampName,
                    onClaimStamp: {
                        showCompletion = false
                        showQuestion = false
                        onGoToProfile()
                    },
                    onClose: {
                        showCompletion = false
                    }
                )

            } else {

                QuestView(
                    country: country,
                    points: totalPoints,
                    questionIndex: questionIndex,
                    totalQuestions: totalQuestions,
                    isStarted: hasStartedQuest,
                    isCompleted: isQuestCompleted,
                    progressStore: progressStore,

                    onResumeQuest: {
                        markQuestAsStarted()
                        showQuestion = true
                    },

                    onResumeCountry: onSelectQuest
                )

                .navigationDestination(isPresented: $showQuestion) {

                    QuestionView(
                        country: country,
                        questions: selectedQuestions,
                        questionIndex: questionIndex,
                        onNextQuestion: { isCorrect in
                            handleNextQuestion(isCorrect: isCorrect)
                        }
                    )
                    .id(questionIndex)
                    .toolbar(.hidden, for: .navigationBar)
                    .toolbar(.hidden, for: .tabBar)
                }
            }
        }

        .toolbar(.hidden, for: .navigationBar)

        .onAppear {
            if autoResume {
                markQuestAsStarted()
                showQuestion = true
                onAutoResumeHandled()
            }
        }
    }


    // MARK: - Save Progress

    private func saveProgress() {

        let progress = QuestProgress(
            questionTexts: selectedQuestions.map { $0.question },
            questionIndex: questionIndex,
            points: points,
            isStarted: true,
            isCompleted: isQuestCompleted
        )

        progressStore.save(progress, for: country.name)
    }


    private func markQuestAsStarted() {

        if !hasStartedQuest {
            saveProgress()
        }
    }


    // MARK: - Handle Questions

    private func handleNextQuestion(isCorrect: Bool) {

        guard isCorrect else { return }

        points += 10
        totalPoints += 10

        if isLastQuestion {

            isQuestCompleted = true

            saveProgress()
            saveCountryStamp()

            showQuestion = false
            showCompletion = true

        } else {

            questionIndex += 1
            saveProgress()
        }
    }


    // MARK: - Save Country Stamp

    private func saveCountryStamp() {

        var savedStamps = earnedCountryStamps
            .split(separator: "|")
            .map(String.init)

        if !savedStamps.contains(stampName) {
            savedStamps.append(stampName)
            earnedCountryStamps = savedStamps.joined(separator: "|")
        }
    }
}
