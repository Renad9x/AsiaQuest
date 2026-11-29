//
//  FavoritesView.swift
//  Asia
//
//  Created by Renad on 12/06/1448 AH.
//


import SwiftUI

struct FavoritesView: View {

    // MARK: - Favorites Storage

    @AppStorage("favoriteCountries")
    private var favoriteCountries = ""

    @State private var searchText = ""

    // MARK: - Start Quest Callback

    var onStartQuest: (Country) -> Void = { _ in }

    // MARK: - Favorite Countries

    private let favoriteCountryItems = [
        ("bahrain", "Bahrain", "bahrin"),
        ("china", "China", "china"),
        ("india", "India", "india"),
        ("japan", "Japan", "japan"),
        ("kuwait", "Kuwait", "kuwait"),
        ("oman", "Oman", "oman"),
        ("qatar", "Qatar", "qatar"),
        ("saudi", "Saudi Arabia", "saudi"),
        ("thailand", "Thailand", "thailand"),
        ("uae", "UAE", "uae"),
        ("vietnam", "Vietnam", "vietnam")
    ]

    // MARK: - Favorite IDs

    private var favoriteIDs: Set<String> {
        Set(
            favoriteCountries
                .split(separator: "|")
                .map(String.init)
        )
    }

    // MARK: - Filtered Countries

    private var savedCountries: [(String, String, String)] {
        favoriteCountryItems.filter { country in
            favoriteIDs.contains(country.0) &&
            (
                searchText.isEmpty ||
                country.1.localizedCaseInsensitiveContains(searchText)
            )
        }
    }

    // MARK: - Find Country Model

    private func countryModel(for imageName: String) -> Country? {
        countries.first { country in
            country.imageName == imageName
        }
    }

    // MARK: - Body

    var body: some View {

        VStack(spacing: 0) {

            // Search Bar

            HStack {

                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)

                TextField("Search", text: $searchText)
            }
            .padding()
            .background(Color.gray.opacity(0.10))
            .clipShape(Capsule())
            .padding(.horizontal)
            .padding(.top, 12)

            // Favorite Countries

            ScrollView {

                LazyVStack(spacing: 20) {

                    if favoriteIDs.isEmpty {

                        Text("No favorites yet")
                            .foregroundColor(.gray)
                            .padding(.top, 60)

                    } else if savedCountries.isEmpty {

                        Text("No matching countries")
                            .foregroundColor(.gray)
                            .padding(.top, 60)

                    } else {

                        ForEach(savedCountries, id: \.0) { country in

                            if let selectedCountry = countryModel(for: country.2) {

                                VStack(spacing: 0) {

                                    // Country Image

                                    ZStack(alignment: .bottomLeading) {

                                        Image(country.2)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(height: 210)
                                            .frame(maxWidth: .infinity)
                                            .clipped()

                                        // Remove Favorite Button

                                        VStack {

                                            HStack {

                                                Spacer()

                                                Button {
                                                    removeFavorite(country.0)
                                                } label: {

                                                    Image(systemName: "heart.fill")
                                                        .font(.title2)
                                                        .foregroundColor(.red)
                                                        .padding(12)
                                                        .background(.white)
                                                        .clipShape(Circle())
                                                }
                                            }

                                            Spacer()
                                        }
                                        .padding(12)
                                    }

                                    // Country Information

                                    VStack(alignment: .leading, spacing: 16) {

                                        Text(country.1)
                                            .font(.title2.bold())
                                            .foregroundColor(.black)

                                        // Action Buttons

                                        HStack(spacing: 12) {

                                            // Read More

                                            NavigationLink {
                                                CountryDetailView(
                                                    country: selectedCountry,
                                                    onStartQuest: {
                                                        onStartQuest(selectedCountry)
                                                    }
                                                )
                                            } label: {

                                                Text("Read More")
                                                    .font(.system(size: 15, weight: .semibold))
                                                    .foregroundColor(Color("DarkRed"))
                                                    .frame(maxWidth: .infinity)
                                                    .padding(.vertical, 14)
                                                    .background(.white)
                                                    .overlay {
                                                        Capsule()
                                                            .stroke(
                                                                Color("DarkRed"),
                                                                lineWidth: 1.5
                                                            )
                                                    }
                                                    .clipShape(Capsule())
                                            }
                                            .buttonStyle(.plain)

                                            // Start Quest

                                            Button {
                                                onStartQuest(selectedCountry)
                                            } label: {

                                                Text("Start Quest")
                                                    .font(.system(size: 15, weight: .semibold))
                                                    .foregroundColor(.white)
                                                    .frame(maxWidth: .infinity)
                                                    .padding(.vertical, 14)
                                                    .background(Color("DarkRed"))
                                                    .clipShape(Capsule())
                                            }
                                            .buttonStyle(.plain)
                                        }
                                    }
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(20)
                                }
                                .background(.white)
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 25)
                                )
                                .overlay {
                                    RoundedRectangle(cornerRadius: 25)
                                        .stroke(
                                            Color.gray.opacity(0.15),
                                            lineWidth: 1
                                        )
                                }
                            }
                        }
                    }
                }
                .padding()
            }
        }
        .background(Color("BG"))
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            // Favorites Header
            ToolbarItem(placement: .topBarLeading) {
                Text("Favorites")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(Color("DarkRed"))
                    .fixedSize(horizontal: true, vertical: false)
            }
            .sharedBackgroundVisibility(.hidden)
        }
    }

    // MARK: - Remove Favorite

    private func removeFavorite(_ id: String) {

        var updated = favoriteIDs
        updated.remove(id)

        favoriteCountries = updated
            .sorted()
            .joined(separator: "|")
    }
}

// MARK: - Country Favorite Button

struct CountryFavoriteButton: View {

    let countryID: String

    @AppStorage("favoriteCountries")
    private var favoriteCountries = ""

    // Check Favorite Status

    private var isFavorite: Bool {
        favoriteCountries
            .split(separator: "|")
            .map(String.init)
            .contains(countryID)
    }

    // Button

    var body: some View {

        Button {

            var favorites = Set(
                favoriteCountries
                    .split(separator: "|")
                    .map(String.init)
            )

            if favorites.contains(countryID) {
                favorites.remove(countryID)
            } else {
                favorites.insert(countryID)
            }

            favoriteCountries = favorites
                .sorted()
                .joined(separator: "|")

        } label: {

            Image(systemName: isFavorite ? "heart.fill" : "heart")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(isFavorite ? .red : .black)
                .frame(width: 42, height: 42)
                .background(.white)
                .clipShape(Circle())
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        FavoritesView()
    }
}
