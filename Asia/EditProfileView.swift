//
//  EditProfileView.swift
//  Asia
//
//  Created by Renad on 12/06/1448 AH.
//


import SwiftUI

struct EditProfileView: View {

    // MARK: - Navigation
    @Environment(\.dismiss) private var dismiss

    // MARK: - Saved Account Data
    @AppStorage("userName") private var userName = ""
    @AppStorage("userAvatar") private var userAvatar = ""
    @AppStorage("userPassport") private var userPassport = ""
    @AppStorage("userPassportName") private var userPassportName = ""

    // MARK: - Editable Information
    @State private var name = ""
    @State private var selectedAvatar = ""
    @State private var selectedPassport = ""
    @State private var passportPage = 0

    // MARK: - Avatar Options
    private let avatars = [
        "avatar_india_female",
        "avatar_india_male",
        "avatar_japan_male",
        "avatar_saudi_female",
        "avatar_saudi_male",
        "avatar_vietnam_female"
    ]

    // MARK: - Passport Options
    private let passports = [
        "passport_mini_bahrain",
        "passport_mini_china",
        "passport_mini_india",
        "passport_mini_japan",
        "passport_mini_kuwait",
        "passport_mini_oman",
        "passport_mini_qatar",
        "passport_mini_saudi",
        "passport_mini_thailand",
        "passport_mini_uae",
        "passport_mini_vietnam"
    ]

    private let passportNames = [
        "BAHRAIN",
        "CHINA",
        "INDIA",
        "JAPAN",
        "KUWAIT",
        "OMAN",
        "QATAR",
        "SAUDI ARABIA",
        "THAILAND",
        "UAE",
        "VIETNAM"
    ]

    // MARK: - Passport Pages
    private var passportPageCount: Int {
        max(1, (passports.count + 3) / 4)
    }

    private var visiblePassportIndices: [Int] {
        let startIndex = passportPage * 4
        return Array(passports.indices.dropFirst(startIndex).prefix(4))
    }

    // MARK: - Body
    var body: some View {
        ZStack {
            Color("BG")
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 25) {

                    // MARK: Header
                    VStack(alignment: .leading, spacing: 8) {

                        Text("Update your personal information")
                            .font(.title2)
                            .foregroundColor(Color("DarkRed"))
                    }

                    // MARK: Name
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Your Name")
                            .font(.headline)

                        TextField("Enter your name", text: $name)
                            .padding()
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }

                    // MARK: Avatar
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Choose Your Avatar")
                            .font(.headline)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 15) {
                                ForEach(avatars, id: \.self) { avatar in
                                    Button {
                                        selectedAvatar = avatar
                                    } label: {
                                        Image(avatar)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 85, height: 85)
                                            .padding(5)
                                            .background(.white)
                                            .clipShape(Circle())
                                            .overlay {
                                                Circle()
                                                    .stroke(
                                                        selectedAvatar == avatar
                                                        ? Color("DarkRed")
                                                        : Color.clear,
                                                        lineWidth: 2
                                                    )
                                            }
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                    }

                    // MARK: Passport
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Choose Your Passport")
                            .font(.headline)

                        LazyVGrid(
                            columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ],
                            spacing: 15
                        ) {
                            ForEach(visiblePassportIndices, id: \.self) { index in
                                Button {
                                    selectedPassport = passports[index]
                                } label: {
                                    VStack(spacing: 6) {
                                        Image(passports[index])
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: 75)

                                        Text(passportNames[index])
                                            .font(.caption2)
                                            .fontWeight(.medium)
                                            .foregroundStyle(.primary)
                                    }
                                    .padding(8)
                                    .frame(maxWidth: .infinity)
                                    .background(.white)
                                    .clipShape(RoundedRectangle(cornerRadius: 16))
                                    .overlay {
                                        RoundedRectangle(cornerRadius: 16)
                                            .stroke(
                                                selectedPassport == passports[index]
                                                ? Color("DarkRed")
                                                : Color.clear,
                                                lineWidth: 2
                                            )
                                    }
                                }
                                .buttonStyle(.plain)
                            }
                        }

                        // MARK: Passport Navigation
                        if passportPageCount > 1 {
                            HStack {
                                Button {
                                    withAnimation(.easeInOut) {
                                        passportPage -= 1
                                    }
                                } label: {
                                    Image(systemName: "chevron.left")
                                        .font(.system(size: 15, weight: .bold))
                                        .foregroundColor(
                                            passportPage == 0
                                            ? .gray.opacity(0.3)
                                            : Color("DarkRed")
                                        )
                                        .frame(width: 38, height: 38)
                                }
                                .disabled(passportPage == 0)

                                Spacer()

                                Text("\(passportPage + 1) / \(passportPageCount)")
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundColor(.gray)

                                Spacer()

                                Button {
                                    withAnimation(.easeInOut) {
                                        passportPage += 1
                                    }
                                } label: {
                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 15, weight: .bold))
                                        .foregroundColor(
                                            passportPage == passportPageCount - 1
                                            ? .gray.opacity(0.3)
                                            : Color("DarkRed")
                                        )
                                        .frame(width: 38, height: 38)
                                }
                                .disabled(passportPage == passportPageCount - 1)
                            }
                            .padding(.top, 2)
                        }
                    }

                    // MARK: Save Changes
                    Button {
                        saveChanges()
                    } label: {
                        Text("Save Changes")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                name.trimmingCharacters(in: .whitespaces).isEmpty
                                ? Color.gray
                                : Color("DarkRed")
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    .disabled(
                        name.trimmingCharacters(in: .whitespaces).isEmpty
                    )
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 20)
            }
        }
        .navigationTitle("Edit Your Profile")
        
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            loadCurrentData()
        }
    }

    // MARK: - Load Current Data
    private func loadCurrentData() {
        name = userName
        selectedAvatar = userAvatar
        selectedPassport = userPassport

        if let index = passports.firstIndex(of: userPassport) {
            passportPage = index / 4
        }
    }

    // MARK: - Save Changes
    private func saveChanges() {
        userName = name.trimmingCharacters(in: .whitespaces)
        userAvatar = selectedAvatar
        userPassport = selectedPassport

        if let index = passports.firstIndex(of: selectedPassport) {
            userPassportName = passportNames[index]
        }

        dismiss()
    }
}

#Preview {
    NavigationStack {
        EditProfileView()
    }
}
