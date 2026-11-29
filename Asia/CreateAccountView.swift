//
//  CreateAccountView.swift
//  Asia
//
//  Created by Renad on 09/06/1448 AH.
//

import SwiftUI

struct CreateAccountView: View {

    // MARK: - User Information
    @State private var name = ""
    @State private var selectedAvatar = "avatar_india_female"
    @State private var selectedPassportIndex = 0
    @State private var passportPage = 0

    // MARK: - Saved Account Data
    @AppStorage("userName") private var userName = ""
    @AppStorage("userAvatar") private var userAvatar = ""
    @AppStorage("userPassport") private var userPassport = ""
    @AppStorage("userPassportName") private var userPassportName = ""
    @AppStorage("hasJoined") private var hasCreatedAccount = false

    // MARK: - Profile Options
    private var avatars: [AvatarOption] {
        ProfileOptions.avatars
    }

    private var passportOptions: [PassportOption] {
        ProfileOptions.passports
    }

    // MARK: - Passport Pages (4 per page)
    private var passportPageCount: Int {
        max(1, (passportOptions.count + 3) / 4)
    }

    private var visiblePassports: [PassportOption] {
        let startIndex = passportPage * 4
        return Array(passportOptions.dropFirst(startIndex).prefix(4))
    }

    private var currentPassport: PassportOption {
        passportOptions.first(where: {
            $0.id == selectedPassportIndex
        }) ?? passportOptions[0]
    }

    // MARK: - Body
    var body: some View {
        ZStack {
            Color("BG")
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 12) {

                    // MARK: Header
                    Text("Let's personalize your journey!")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundStyle(Color("DarkRed"))
                        .padding(.top, 8)

                    // MARK: Name Card
                    VStack(alignment: .leading, spacing: 10) {
                        Label("Your Name:", systemImage: "person.crop.square")
                            .font(.headline)
                            .foregroundStyle(.primary)

                        HStack(spacing: 10) {
                            TextField("Enter your name", text: $name)
                                .textInputAutocapitalization(.words)
                                .autocorrectionDisabled()

                            Image(systemName: "square.and.pencil")
                                .foregroundStyle(Color(.black).opacity(0.75))
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 13)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .overlay {
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .stroke(Color.black.opacity(0.10), lineWidth: 1)
                        }
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white.opacity(0.96))
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                    .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 4)

                    // MARK: Avatar Card
                    VStack(alignment: .leading, spacing: 12) {
                        Label("Choose Your Avatar:", systemImage: "person.circle")
                            .font(.headline)
                            .foregroundStyle(.primary)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 10) {
                                ForEach(avatars) { avatar in
                                    let isSelected = selectedAvatar == avatar.imageName

                                    Button {
                                        withAnimation(.snappy(duration: 0.2)) {
                                            selectedAvatar = avatar.imageName
                                        }
                                    } label: {
                                        VStack(spacing: 6) {
                                            Image(avatar.imageName)
                                                .resizable()
                                                .scaledToFit()
                                                .frame(width: 72, height: 72)
                                                .padding(6)
                                                .background(Color("BG").opacity(0.55))
                                                .clipShape(Circle())
                                        }
                                        .padding(10)
                                        .background(Color.white)
                                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                                        .overlay {
                                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                                .stroke(
                                                    isSelected ? Color("DarkRed") : Color.black.opacity(0.10),
                                                    lineWidth: isSelected ? 2 : 1
                                                )
                                        }
                                        .overlay(alignment: .topTrailing) {
                                            if isSelected {
                                                Image(systemName: "checkmark")
                                                    .font(.system(size: 10, weight: .bold))
                                                    .foregroundStyle(.white)
                                                    .frame(width: 20, height: 20)
                                                    .background(Color("DarkRed"))
                                                    .clipShape(Circle())
                                                    .offset(x: 5, y: -5)
                                            }
                                        }
                                        .shadow(
                                            color: isSelected ? Color("DarkRed").opacity(0.14) : Color.black.opacity(0.03),
                                            radius: 6,
                                            x: 0,
                                            y: 3
                                        )
                                    }
                                    .buttonStyle(.plain)
                                    .padding(.top, 6)
                                    .padding(.trailing, 6)
                                }
                            }
                        }
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white.opacity(0.96))
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                    .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 4)

                    // MARK: Passport Card
                    VStack(alignment: .leading, spacing: 10) {
                        Label("Choose Your Passport:", systemImage: "book.closed")
                            .font(.headline)
                            .foregroundStyle(.primary)

                        LazyVGrid(
                            columns: [
                                GridItem(.flexible(), spacing: 10),
                                GridItem(.flexible(), spacing: 10)
                            ],
                            spacing: 12
                        ) {
                            ForEach(visiblePassports) { option in
                                let isSelected = selectedPassportIndex == option.id

                                Button {
                                    withAnimation(.snappy(duration: 0.2)) {
                                        selectedPassportIndex = option.id
                                    }
                                } label: {
                                    VStack(spacing: 8) {
                                        Image(option.imageName)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: 86)

                                        Text(option.displayName)
                                            .font(.caption2)
                                            .fontWeight(.semibold)
                                            .foregroundStyle(isSelected ? Color("DarkRed") : .primary)
                                            .lineLimit(1)
                                            .minimumScaleFactor(0.8)
                                    }
                                    .padding(8)
                                    .frame(maxWidth: .infinity)
                                    .background(Color.white)
                                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                                    .overlay {
                                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                                            .stroke(
                                                isSelected ? Color("DarkRed") : Color.black.opacity(0.10),
                                                lineWidth: isSelected ? 2 : 1
                                            )
                                    }
                                    .overlay(alignment: .topTrailing) {
                                        if isSelected {
                                            Image(systemName: "checkmark")
                                                .font(.system(size: 10, weight: .bold))
                                                .foregroundStyle(.white)
                                                .frame(width: 20, height: 20)
                                                .background(Color("DarkRed"))
                                                .clipShape(Circle())
                                                .offset(x: 5, y: -5)
                                        }
                                    }
                                    .shadow(
                                        color: isSelected ? Color("DarkRed").opacity(0.14) : Color.black.opacity(0.03),
                                        radius: 6,
                                        x: 0,
                                        y: 3
                                    )
                                }
                                .buttonStyle(.plain)
                                .padding(.top, 5)
                                .padding(.trailing, 5)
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
                                        .font(.system(size: 14, weight: .bold))
                                        .foregroundStyle(
                                            passportPage == 0
                                            ? Color.gray.opacity(0.35)
                                            : Color("DarkRed")
                                        )
                                        .frame(width: 36, height: 36)
                                        .background(Color("BG").opacity(0.7))
                                        .clipShape(Circle())
                                }
                                .disabled(passportPage == 0)

                                Spacer()

                                Text("\(passportPage + 1) / \(passportPageCount)")
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundStyle(.secondary)

                                Spacer()

                                Button {
                                    withAnimation(.easeInOut) {
                                        passportPage += 1
                                    }
                                } label: {
                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 14, weight: .bold))
                                        .foregroundStyle(
                                            passportPage == passportPageCount - 1
                                            ? Color.gray.opacity(0.35)
                                            : Color("DarkRed")
                                        )
                                        .frame(width: 36, height: 36)
                                        .background(Color("BG").opacity(0.7))
                                        .clipShape(Circle())
                                }
                                .disabled(passportPage == passportPageCount - 1)
                            }
                            .padding(.top, 4)
                        }
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white.opacity(0.96))
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                    .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 4)

                    // MARK: Create Account Button
                    Button {
                        saveAccount()
                    } label: {
                        Text("Start Your Journey")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(
                                name.trimmingCharacters(in: .whitespaces).isEmpty
                                ? Color.gray.opacity(0.55)
                                : Color("DarkRed")
                            )
                            .clipShape(Capsule())
                            .shadow(
                                color: name.trimmingCharacters(in: .whitespaces).isEmpty
                                ? Color.clear
                                : Color("DarkRed").opacity(0.28),
                                radius: 10,
                                x: 0,
                                y: 5
                            )
                    }
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                    .padding(.top, 4)
                    .padding(.bottom, 16)
                }
                .padding(.horizontal, 16)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Save Account
    private func saveAccount() {
        userName = name.trimmingCharacters(in: .whitespaces)
        userAvatar = selectedAvatar
        userPassport = currentPassport.imageName
        userPassportName = currentPassport.displayName
        hasCreatedAccount = true
    }
}

#Preview {
    NavigationStack {
        CreateAccountView()
    }
}

