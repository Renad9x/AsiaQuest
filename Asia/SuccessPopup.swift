//
//  SuccessPopup.swift
//  Asia
//
//  Created by Renad on 08/06/1448 AH.
//


//import SwiftUI
//
//struct SuccessPopup: View {
//
//    let isLastQuestion: Bool
//    let stampName: String
//
//    let onContinue: () -> Void
//    let onComplete: () -> Void
//
//    var body: some View {
//
//        ZStack {
//
//            // Background Overlay
//            Color.black.opacity(0.45)
//                .ignoresSafeArea()
//
//            VStack(spacing: 18) {
//
//                // Country Stamp
//                Image(stampName)
//                    .resizable()
//                    .scaledToFit()
//                    .frame(width: 130, height: 130)
//
//                // Title
//                Text("Amazing Job!")
//                    .font(.title)
//                    .fontWeight(.bold)
//                    .foregroundStyle(.primary)
//
//                Text("You got the correct answer!")
//                    .font(.subheadline)
//                    .foregroundStyle(.secondary)
//                    .multilineTextAlignment(.center)
//
//                // Continue Button
//                Button {
//
//                    if isLastQuestion {
//                        onComplete()
//                    } else {
//                        onContinue()
//                    }
//
//                } label: {
//
//                    Text(isLastQuestion ? "Complete Quest" : "Next Question")
//                        .fontWeight(.bold)
//                        .foregroundStyle(.white)
//                        .frame(maxWidth: .infinity)
//                        .padding(.vertical, 15)
//                        .background(
//                            Color("DarkRed"),
//                            in: Capsule()
//                        )
//                }
//            }
//            .padding(28)
//            .frame(maxWidth: 320)
//            .background(
//                Color("BG"),
//                in: RoundedRectangle(cornerRadius: 28)
//            )
//            .shadow(color: .black.opacity(0.15), radius: 20)
//            .padding(24)
//        }
//    }
//}
//
//#Preview {
//    SuccessPopup(
//        isLastQuestion: false,
//        stampName: "stamp_china",
//        onContinue: {},
//        onComplete: {}
//    )
//}
