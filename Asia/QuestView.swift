//
//  QuestView.swift
//  Asia
//
//  Created by Renad on 08/06/1448 AH.
// صفحة الكويست

import SwiftUI

struct QuestView: View {

    // MARK: - Properties

    var country: Country? = nil
    var points: Int = 0
    var questionIndex: Int = 0
    var totalQuestions: Int = 5

    var isStarted: Bool = false
    var isCompleted: Bool = false

    @ObservedObject var progressStore: QuestProgressStore

    var onResumeQuest: () -> Void = {}
    var onResumeCountry: (Country) -> Void = { _ in }
    var onChooseCountry: () -> Void = {}


    // MARK: - User Name

    @AppStorage("userName")
    private var userName = ""

    private var greeting: String {

        let name = userName.trimmingCharacters(in: .whitespaces)

        return name.isEmpty ? "Hi, Explorer!" : "Hi, \(name)!"
    }


    // MARK: - Incomplete Quests

    private var incompleteCountries: [Country] {

        countries.filter { country in

            guard let progress = progressStore.progress(for: country.name) else {
                return false
            }

            return progress.isStarted
                && !progress.isCompleted
                && country.name != self.country?.name
        }
    }


    private var progress: Double {

        if isCompleted {
            return 1
        }

        guard totalQuestions > 0 else {
            return 0
        }

        return min(
            Double(questionIndex) / Double(totalQuestions),
            1
        )
    }


    // MARK: - Main View

    var body: some View {

        ZStack {

            Color("BG")
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {

                VStack(alignment: .leading, spacing: 18) {

                    // Header

                    HStack(spacing: 14) {

                        Text("Quest")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundStyle(Color("DarkRed"))

                        Spacer()
                    }
                    .frame(minHeight: 48, alignment: .leading)
                    .padding(.horizontal, 2)
                    .padding(.top, 12)
                    .padding(.bottom, 2)

                    Divider()


                    // Welcome Message

                    Text(greeting)
                        .font(
                            .system(
                                size: 25,
                                weight: .bold,
                                design: .serif
                            )
                        )


                    // Points Card

                    HStack {

                        statCard(
                            title: "Points",
                            value: "\(points)",
                            symbol: "star.circle.fill"
                        )
                    }


                    // Selected Country Quest

                    if let country = country {

                        Text("Continue Your Journey")
                            .font(
                                .system(
                                    size: 21,
                                    weight: .bold,
                                    design: .serif
                                )
                            )


                        // Country Image

                        ZStack(alignment: .bottomLeading) {

                            Image(country.imageName)
                                .resizable()
                                .scaledToFill()
                                .frame(height: 190)
                                .frame(maxWidth: .infinity)
                                .clipped()

                            LinearGradient(
                                colors: [
                                    .clear,
                                    .black.opacity(0.75)
                                ],
                                startPoint: .center,
                                endPoint: .bottom
                            )

                            VStack(alignment: .leading, spacing: 7) {

                                Text("\(country.name.uppercased()) MISSION")
                                    .font(
                                        .system(
                                            size: 11,
                                            weight: .bold
                                        )
                                    )
                                    .foregroundStyle(.yellow)

                                Text(
                                    isCompleted
                                    ? "Culture discovered!"
                                    : "Explore the culture"
                                )
                                .font(
                                    .system(
                                        size: 20,
                                        weight: .bold
                                    )
                                )
                                .foregroundStyle(.white)
                            }
                            .padding(16)
                        }
                        .frame(height: 190)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 18)
                        )


                        // Progress Card

                        VStack(alignment: .leading, spacing: 12) {

                            HStack {

                                Text(
                                    isCompleted
                                    ? "Quest Completed"
                                    : "Your Progress"
                                )
                                .font(
                                    .system(
                                        size: 16,
                                        weight: .bold
                                    )
                                )

                                Spacer()

                                Text("\(Int(progress * 100))%")
                                    .font(
                                        .system(
                                            size: 14,
                                            weight: .bold
                                        )
                                    )
                                    .foregroundStyle(.blue)
                            }

                            ProgressView(value: progress)
                                .tint(.blue)


                            if isCompleted {

                                Text("You completed this quest!")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)

                            } else {

                                Button {
                                    onResumeQuest()
                                } label: {
                                    redButton(
                                        isStarted
                                        ? "Resume Quest"
                                        : "Start Quest"
                                    )
                                }
                            }
                        }
                        .padding(16)
                        .background(.white)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 18)
                        )
                        .shadow(
                            color: .black.opacity(0.05),
                            radius: 5,
                            y: 3
                        )

                    } else {

                        // No Quest Yet

                        Button(action: onChooseCountry) {
                            VStack(spacing: 14) {

                                Image(systemName: "map.fill")
                                    .font(.system(size: 38))
                                    .foregroundStyle(Color("DarkRed"))

                                Text("Choose a country")
                                    .font(
                                        .system(
                                            size: 20,
                                            weight: .bold,
                                            design: .serif
                                        )
                                    )

                                Text("Tap to choose your next destination.")
                                    .font(.system(size: 14))
                                    .foregroundStyle(.secondary)
                                    .multilineTextAlignment(.center)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 35)
                            .padding(.horizontal, 20)
                            .background(.white)
                            .clipShape(
                                RoundedRectangle(cornerRadius: 18)
                            )
                            .shadow(
                                color: .black.opacity(0.05),
                                radius: 5,
                                y: 3
                            )
                            .contentShape(RoundedRectangle(cornerRadius: 18))
                        }
                        .buttonStyle(.plain)
                    }


                    // MARK: - Incomplete Quests List

                    if !incompleteCountries.isEmpty {

                        Text("Your Active Quests")
                            .font(
                                .system(
                                    size: 21,
                                    weight: .bold,
                                    design: .serif
                                )
                            )
                            .padding(.top, 8)


                        ForEach(incompleteCountries) { questCountry in

                            if let savedProgress = progressStore.progress(
                                for: questCountry.name
                            ) {

                                Button {

                                    onResumeCountry(questCountry)

                                } label: {

                                    HStack(spacing: 12) {

                                        Image(questCountry.imageName)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 75, height: 75)
                                            .clipShape(
                                                RoundedRectangle(cornerRadius: 12)
                                            )

                                        VStack(alignment: .leading, spacing: 7) {

                                            Text("\(questCountry.flag) \(questCountry.name)")
                                                .font(.headline)
                                                .fontWeight(.bold)
                                                .foregroundStyle(.primary)

                                            Text(
                                                "Question \(min(savedProgress.questionIndex + 1, savedProgress.questionTexts.count)) of \(savedProgress.questionTexts.count)"
                                            )
                                            .font(.caption)
                                            .foregroundStyle(.secondary)

                                            ProgressView(
                                                value: Double(savedProgress.questionIndex),
                                                total: Double(max(savedProgress.questionTexts.count, 1))
                                            )
                                            .tint(.blue)
                                        }

                                        Spacer(minLength: 5)

                                        Image(systemName: "chevron.right")
                                            .foregroundStyle(Color("DarkRed"))
                                    }
                                    .padding(16)
                                    .background(.white)
                                    .clipShape(
                                        RoundedRectangle(cornerRadius: 22)
                                    )
                                    .overlay {
                                        RoundedRectangle(cornerRadius: 22)
                                            .stroke(Color("S"), lineWidth: 1)
                                    }
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    Spacer(minLength: 15)
                }
                .padding(.horizontal, 18)
                .padding(.bottom, 20)
            }
        }
    }


    // MARK: - Red Button

    private func redButton(_ title: String) -> some View {

        Text(title)
            .font(.system(size: 16, weight: .bold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 15)
            .background(
                Color("DarkRed"),
                in: Capsule()
            )
    }


    // MARK: - Statistics Card

    private func statCard(
        title: String,
        value: String,
        symbol: String
    ) -> some View {

        HStack(spacing: 10) {

            Image(systemName: symbol)
                .font(.system(size: 19))
                .foregroundStyle(Color("DarkRed"))

            VStack(alignment: .leading, spacing: 4) {

                Text(title)
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)

                Text(value)
                    .font(.system(size: 18, weight: .bold))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }

            Spacer(minLength: 0)
        }
        .padding(13)
        .frame(maxWidth: .infinity)
        .background(.white)
        .clipShape(
            RoundedRectangle(cornerRadius: 16)
        )
    }
}
