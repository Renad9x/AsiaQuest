//
//  ContentView.swift
//  Asia
//
//  Created by Renad on 07/06/1448 AH.
//


import SwiftUI

struct ContentView: View {

    @State private var selectedTab = 0
    @State private var selectedQuestCountry: Country?


    @State private var autoResumeSelectedQuest = false
    @StateObject private var progressStore = QuestProgressStore()


    @AppStorage("hasCreatedAccount")
    private var hasCreatedAccount = false


    @AppStorage("totalPoints")
    private var totalPoints = 0


    var body: some View {

        Group {

            if hasCreatedAccount {


                TabView(selection: $selectedTab) {


                    HomeView(
                        onStartQuest: { country in
                            selectedQuestCountry = country
                            autoResumeSelectedQuest = false
                            selectedTab = 1
                        }
                    )
                    .tabItem {
                        Label("Home", systemImage: "house.fill")
                    }
                    .tag(0)


                    Group {

                        if let country = selectedQuestCountry {

                            QuestFlowView(
                                country: country,
                                progressStore: progressStore,
                                onGoToProfile: {
                                    selectedTab = 2
                                },
                                onSelectQuest: { selectedCountry in
                                    selectedQuestCountry = selectedCountry
                                    autoResumeSelectedQuest = true
                                },
                                autoResume: autoResumeSelectedQuest,
                                onAutoResumeHandled: {
                                    autoResumeSelectedQuest = false
                                }
                            )
                            .id(country.name)

                        } else {

                            QuestView(
                                points: totalPoints,
                                progressStore: progressStore,
                                onResumeCountry: { country in
                                    selectedQuestCountry = country
                                    autoResumeSelectedQuest = true
                                },
                                onChooseCountry: {
                                    selectedTab = 0
                                }
                            )
                        }
                    }
                    .tabItem {
                        Label(
                            "Quest",
                            systemImage: "questionmark.circle"
                        )
                    }
                    .tag(1)


                    NavigationStack {

                        ProfileView(
                            onStartQuest: { country in
                                selectedQuestCountry = country
                                autoResumeSelectedQuest = false
                                selectedTab = 1
                            }
                        )
                    }
                    .tabItem {
                        Label("Profile", systemImage: "person.fill")
                    }
                    .tag(2)
                }
                .tint(Color("DarkRed"))

            } else {


                NavigationStack {
                    WelcomeView()
                }
            }
        }
        .onAppear {
            guard selectedQuestCountry == nil else { return }

            selectedQuestCountry = countries.first { country in
                guard let progress = progressStore.progress(for: country.name) else {
                    return false
                }
                return progress.isStarted && !progress.isCompleted
            }
        }
    }
}

#Preview {
    ContentView()
}
