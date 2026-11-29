//
//  ProfileView.swift
//  Asia
//
//  Created by Renad on 09/06/1448 AH.
//


import SwiftUI

struct ProfileView: View {
    var onStartQuest: (Country) -> Void = { _ in }

    // MARK: - User Information
    @AppStorage("userName") private var userName = ""
    @AppStorage("userAvatar") private var userAvatar = ""
    @AppStorage("userPassport") private var userPassport = ""

    // MARK: - Earned Stamps
    @AppStorage("earnedCountryStamps")
    private var earnedCountryStamps = ""

    @State private var stampPage = 0

    // MARK: - Passport Image
    private var widePassport: String {
        userPassport.replacingOccurrences(
            of: "passport_mini_",
            with: "passport_wide_"
        )
    }

    // MARK: - Stamps List
    private var stamps: [String] {
        earnedCountryStamps
            .split(separator: "|")
            .map(String.init)
    }

    // MARK: - Stamp Pages
    private var stampPageCount: Int {
        max(1, (stamps.count + 3) / 4)
    }

    private var visibleStamps: [String] {
        let startIndex = stampPage * 4
        return Array(stamps.dropFirst(startIndex).prefix(4))
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 20) {

                // MARK: Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("Passport")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundStyle(Color("DarkRed"))
                }
                .frame(maxWidth: .infinity, minHeight: 48, alignment: .leading)
                .padding(.horizontal, 2)

                // MARK: Passport
                GeometryReader { geo in
                    ZStack {
                        Image(widePassport)
                            .resizable()
                            .scaledToFit()
                            .frame(width: geo.size.width)

                        // User Avatar
                        if !userAvatar.isEmpty {
                            Image(userAvatar)
                                .resizable()
                                .scaledToFit()
                                .frame(width: geo.size.width * 0.17)
                                .clipShape(Circle())
                                .position(
                                    x: geo.size.width * 0.17,
                                    y: geo.size.height * 0.58
                                )
                        }

                        // User Name on Passport
                        Text(userName.isEmpty ? "Explorer" : userName)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(Color(.colorName))
                            .position(
                                x: geo.size.width * 0.42,
                                y: geo.size.height * 0.55
                            )
                    }
                    .overlay(alignment: .topTrailing) {
                        NavigationLink {
                            EditProfileView()
                        } label: {
                            Image(systemName: "pencil")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(.colorName)
                                .frame(width: 36, height: 36)
                                .shadow(
                                    color: .black.opacity(0.2),
                                    radius: 4
                                )
                        }
                        .buttonStyle(.plain)
                        .padding(.top, 8)
                        .padding(.trailing, 8)
                    }
                }
                .aspectRatio(1.75, contentMode: .fit)

                // MARK: Stamps Base
                VStack(alignment: .leading, spacing: 18) {

                    HStack {
                        Text("VISAS & ENTRY SEALS")
                            .font(.system(size: 17, weight: .bold))
                            .foregroundColor(.black)

                        Spacer()

                        Text("AUTHENTICATED")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(Color("DarkRed"))
                            .padding(8)
                            .overlay {
                                RoundedRectangle(cornerRadius: 6)
                                    .stroke(
                                        Color("DarkRed"),
                                        lineWidth: 1.5
                                    )
                            }
                    }

                    Divider()
                        .overlay(Color.gray.opacity(0.4))

                    // MARK: Stamps
                    if stamps.isEmpty {

                        Text("Complete your country quests to collect stamps!")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 35)

                    } else {

                        LazyVGrid(
                            columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ],
                            spacing: 15
                        ) {
                            ForEach(visibleStamps, id: \.self) { stamp in
                                VStack {
                                    Image(stamp == "stamp_bahrin" ? "stamp_bahrain" : stamp)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 110)
                                }
                                .padding(5)
                                .frame(maxWidth: .infinity)
                                .frame(height: 140)
                                .background(Color("ST"))
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 18)
                                )
                                .overlay {
                                    RoundedRectangle(cornerRadius: 18)
                                        .stroke(
                                            Color("S"),
                                            lineWidth: 1
                                        )
                                }
                            }
                        }

                        // MARK: Stamp Navigation
                        if stampPageCount > 1 {
                            HStack {
                                Button {
                                    withAnimation(.easeInOut) {
                                        stampPage -= 1
                                    }
                                } label: {
                                    Image(systemName: "chevron.left")
                                        .font(.system(size: 15, weight: .bold))
                                        .foregroundColor(
                                            stampPage == 0
                                            ? .gray.opacity(0.3)
                                            : Color("DarkRed")
                                        )
                                        .frame(width: 38, height: 38)
                                }
                                .disabled(stampPage == 0)

                                Spacer()

                                Text("\(stampPage + 1) / \(stampPageCount)")
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundColor(.gray)

                                Spacer()

                                Button {
                                    withAnimation(.easeInOut) {
                                        stampPage += 1
                                    }
                                } label: {
                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 15, weight: .bold))
                                        .foregroundColor(
                                            stampPage == stampPageCount - 1
                                            ? .gray.opacity(0.3)
                                            : Color("DarkRed")
                                        )
                                        .frame(width: 38, height: 38)
                                }
                                .disabled(stampPage == stampPageCount - 1)
                            }
                            .padding(.top, 2)
                        }
                    }
                }
                .padding(14)
                .background(Color("STB"))
                .clipShape(RoundedRectangle(cornerRadius: 28))
                .overlay {
                    RoundedRectangle(cornerRadius: 28)
                        .stroke(Color("S"), lineWidth: 1.5)
                }

                // MARK: Favorites Button
                NavigationLink {
                    FavoritesView(onStartQuest: onStartQuest)
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: "heart.fill")
                            .font(.title2)
                            .foregroundColor(Color("DarkRed"))
                            .padding(13)

                        Text("My Favorites")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.black)

                        Spacer()

                        Image(systemName: "chevron.right")
                            .foregroundColor(Color("DarkRed"))
                    }
                    .padding(16)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 22))
                    .overlay {
                        RoundedRectangle(cornerRadius: 22)
                            .stroke(Color("S"), lineWidth: 1)
                    }
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 18)
            .padding(.top, 12)
            .padding(.bottom, 30)
        }
        .background(Color("BG"))
        .toolbar(.hidden, for: .navigationBar)
        .onChange(of: stamps.count) { _, newCount in
            let lastPage = max(0, (newCount - 1) / 4)
            stampPage = min(stampPage, lastPage)
        }
    }
}

#Preview {
    NavigationStack {
        ProfileView()
    }
}
