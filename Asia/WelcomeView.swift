
import SwiftUI

struct WelcomeView: View {

    var body: some View {

        GeometryReader { geo in

            ZStack {

                Image("خلفية")
                    .resizable()
                    .scaledToFill()
                    .frame(width: geo.size.width, height: geo.size.height)
                    .clipped()

                VStack(spacing: 0) {

                    Spacer()
                        .frame(height: geo.size.height * 0.6)

                    Text("Asia Quest")
                        .font(.system(size: 38, weight: .bold, design: .serif))
                        .foregroundColor(.darkRed)

                    Text("EXPLORE   •   LEARN   •   PLAY")
                        .font(.system(size: 13, weight: .bold))
                        .tracking(2)
                        .foregroundColor(
                            Color(red: 0.35, green: 0.24, blue: 0.22)
                        )
                        .frame(width: 350, height: 48)
                        .background(Color.white.opacity(0.9))
                        .clipShape(Capsule())
                        .overlay(
                            Capsule()
                                .stroke(Color.orange.opacity(0.4), lineWidth: 1)
                        )
                        .shadow(color: .orange.opacity(0.12), radius: 8)
                        .padding(.top, 20)

                    Spacer()

                    NavigationLink(destination: CreateAccountView()) {

                        Text("Start Your journey")
                            .font(.system(size: 16))
                            .foregroundColor(.white)
                            .frame(width: 230, height: 52)
                            .background(.darkRed)
                            .clipShape(Capsule())
                    }
                    .padding(.bottom, geo.size.height * 0.07)
                }
                .frame(width: geo.size.width, height: geo.size.height)
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .ignoresSafeArea()
        .toolbar(.hidden)
    }
}
