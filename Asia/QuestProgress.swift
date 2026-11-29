//
//  QuestProgress.swift
//  Asia
//
//  Created by Renad on 12/06/1448 AH.
//

import SwiftUI
import Combine

// MARK: - Quest Progress Model

struct QuestProgress: Codable {
    var questionTexts: [String]
    var questionIndex: Int
    var points: Int
    var isStarted: Bool
    var isCompleted: Bool

    static func createNew(for country: Country) -> QuestProgress {
        let allQuestions = questionBank[country.name] ?? []
        let selectedQuestions = Array(allQuestions.shuffled().prefix(5))

        return QuestProgress(
            questionTexts: selectedQuestions.map { $0.question },
            questionIndex: 0,
            points: 0,
            isStarted: false,
            isCompleted: false
        )
    }

    func questions(for country: Country) -> [QuizQuestion] {
        let allQuestions = questionBank[country.name] ?? []

        return questionTexts.compactMap { savedText in
            allQuestions.first { $0.question == savedText }
        }
    }
}


// MARK: - Quest Progress Store

final class QuestProgressStore: ObservableObject {

    @Published private(set) var progressByCountry: [String: QuestProgress] = [:]

    private let storageKey = "questProgressByCountry"

    init() {
        loadProgress()
    }

    func progress(for countryName: String) -> QuestProgress? {
        progressByCountry[countryName]
    }

    func save(_ progress: QuestProgress, for countryName: String) {
        progressByCountry[countryName] = progress

        if let data = try? JSONEncoder().encode(progressByCountry) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }

    private func loadProgress() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let savedProgress = try? JSONDecoder().decode(
                [String: QuestProgress].self,
                from: data
              ) else {
            progressByCountry = [:]
            return
        }

        progressByCountry = savedProgress
    }
}
