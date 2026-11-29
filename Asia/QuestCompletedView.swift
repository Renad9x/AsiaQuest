//
//  QuestCompletedView.swift
//  Asia
//
//  Created by Renad on 09/06/1448 AH.
//


import SwiftUI

struct QuestCompletedView: View {

    // MARK: - Country
    let country: Country

    // MARK: - Points
    let points: Int

    // MARK: - Stamp
    let stampName: String

    // MARK: - Actions
    let onClaimStamp: () -> Void
    let onClose: () -> Void

    var body: some View {

        ZStack(alignment: .topTrailing) {

            Color("BG")
                .ignoresSafeArea()

            VStack(spacing: 0) {

                Spacer()

                // Country Stamp
                Image(stampName == "stamp_bahrin" ? "stamp_bahrain" : stampName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 190, height: 190)
                    .padding(25)
                    .background {
                        Circle()
                            .fill(.white)
                            .overlay {
                                Circle()
                                    .stroke(
                                        Color("DarkRed").opacity(0.3),
                                        style: StrokeStyle(
                                            lineWidth: 2,
                                            dash: [6, 5]
                                        )
                                    )
                            }
                    }
                    .shadow(
                        color: .black.opacity(0.08),
                        radius: 12,
                        x: 0,
                        y: 5
                    )
                    .padding(.top, 35)

                // Completion Title
                Text("Quest Completed!")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundStyle(.primary)
                    .padding(.top, 10)

                Text("Another culture discovered!")
                    .font(.caption2)
                    .fontWeight(.bold)
                    .tracking(2)
                    .foregroundStyle(.secondary)

                // Rewards Card
                HStack(spacing: 16) {

                    Image(systemName: "star.circle.fill")
                        .font(.system(size: 38))
                        .foregroundStyle(Color("DarkRed"))

                    VStack(alignment: .leading, spacing: 4) {

                        Text("REWARDS EARNED")
                            .font(.caption2)
                            .fontWeight(.bold)
                            .tracking(1)
                            .foregroundStyle(.secondary)

                        Text("+\(points) Points")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundStyle(Color("DarkRed"))
                    }

                    Spacer()

                    Image(systemName: "sparkles")
                        .font(.title2)
                        .foregroundStyle(Color("DarkRed").opacity(0.6))
                }
                .padding(20)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .shadow(
                    color: .black.opacity(0.05),
                    radius: 10,
                    x: 0,
                    y: 4
                )
                .padding(.horizontal, 30)
                .padding(.top, 35)

                Spacer()

                // Claim Stamp Button
                Button {
                    onClaimStamp()
                } label: {

                    HStack(spacing: 10) {
                        Text("Claim Stamp & Continue")
                        Image(systemName: "arrow.right")
                    }
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 17)
                    .background(
                        Color("DarkRed"),
                        in: Capsule()
                    )
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 25)
            }
            .padding(.top, 25)

            // Close Button
            Button {
                onClose()
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(Color("DarkRed"))
                    .frame(width: 42, height: 42)
                    .background(.white)
                    .clipShape(Circle())
                    .shadow(
                        color: .black.opacity(0.08),
                        radius: 5,
                        x: 0,
                        y: 2
                    )
            }
            .padding(.top, 12)
            .padding(.trailing, 20)
        }
        .toolbar(.hidden, for: .tabBar)
    }
}

#Preview {
    QuestCompletedView(
        country: countries[0],
        points: 30,
        stampName: "stamp_china",
        onClaimStamp: {},
        onClose: {}
    )
}
