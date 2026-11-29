//
//  CountryDetailView.swift
//  Asia
//
//  Created by Renad on 07/06/1448 AH.
// Country Details



import SwiftUI

struct CountryDetailView: View {

    let country: Country
    var onStartQuest: () -> Void = {}

    @Environment(\.dismiss) private var dismiss

    @State private var selectedTab = "Overview"
    @ScaledMetric(relativeTo: .title2) private var factIconHeight: CGFloat = 28

    let tabs = ["Overview", "Culture", "Clothes"]
    private var countryID: String {
        switch country.name.lowercased() {
        case "bahrain": return "bahrain"
        case "china": return "china"
        case "india": return "india"
        case "japan": return "japan"
        case "kuwait": return "kuwait"
        case "oman": return "oman"
        case "qatar": return "qatar"
        case "saudi", "saudi arabia": return "saudi"
        case "thailand": return "thailand"
        case "uae", "united arab emirates": return "uae"
        case "vietnam": return "vietnam"
        default: return country.name.lowercased()
        }
    }
    var body: some View {

        VStack(spacing: 0) {

            // Header

            HStack(spacing: 12) {

                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundStyle(.primary)
                        .frame(width: 48, height: 48)
                        .background(.white)
                        .clipShape(Circle())
                }

                Text("Country Details")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(Color("DarkRed"))

                Spacer()
            }
            .frame(minHeight: 48, alignment: .leading)
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .background(Color("BG"))

            // Scroll

            ScrollView {

                VStack(alignment: .leading, spacing: 24) {

                 
                    // Country Image

                    ZStack(alignment: .bottomLeading) {

                        GeometryReader { geometry in

                            Image(country.imageName)
                                .resizable()
                                .scaledToFill()
                                .frame(
                                    width: geometry.size.width,
                                    height: geometry.size.height
                                )
                                .clipped()
                        }
                        .frame(height: 300)

                        LinearGradient(
                            colors: [
                                .clear,
                                .black.opacity(0.7)
                            ],
                            startPoint: .center,
                            endPoint: .bottom
                        )

                        HStack(alignment: .bottom) {

                            Text(country.name)
                                .font(.system(size: 38, weight: .bold))
                                .foregroundStyle(.white)

                            Spacer()

                            Text(country.flag)
                                .font(.largeTitle)
                        }
                        .padding(20)

                        // Favorite Heart

                        VStack {
                            HStack {
                                Spacer()

                                CountryFavoriteButton(countryID: countryID)
                            }

                            Spacer()
                        }
                        .padding(12)
                    }
                    .frame(height: 300)
                    
                    
                    // Country Information

                    HStack(alignment: .top, spacing: 12) {

                        infoItem(
                            title: "CAPITAL",
                            value: country.capital
                        )

                        infoItem(
                            title: "FLAG",
                            value: country.flag
                        )

                        infoItem(
                            title: "CURRENCY",
                            value: country.currency
                        )
                    }
                    .padding(20)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 22))
                    .shadow(
                        color: .black.opacity(0.06),
                        radius: 5
                    )

                    // Filters

                    HStack(spacing: 4) {

                        ForEach(tabs, id: \.self) { tab in

                            Button {
                                selectedTab = tab
                            } label: {

                                Text(tab.lowercased())
                                    .font(.headline)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .foregroundStyle(
                                        selectedTab == tab
                                        ? .white
                                        : .black
                                    )
                                    .background(
                                        selectedTab == tab
                                        ? Color("DarkRed")
                                        : Color.clear
                                    )
                                    .clipShape(Capsule())
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(5)
                    .background(Color(.systemGray5))
                    .clipShape(Capsule())

                    // Dynamic Content

                    VStack(alignment: .leading, spacing: 12) {

                        HStack(spacing: 12) {

                            Image(systemName: sectionContent.icon)
                                .font(.title2)
                                .foregroundStyle(Color("DarkRed"))
                                .frame(width: 48, height: 48)
                                .background(
                                    Color("DarkRed").opacity(0.1)
                                )
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 14)
                                )

                            Text(sectionContent.title)
                                .font(.title2)
                                .fontWeight(.bold)
                        }

                        Text(sectionContent.description)
                            .font(.body)
                            .lineSpacing(6)
                            .foregroundStyle(.primary)
                            .frame(
                                maxWidth: .infinity,
                                alignment: .leading
                            )
                            .padding(20)
                            .background(.white)
                            .clipShape(
                                RoundedRectangle(cornerRadius: 22)
                            )
                            .shadow(
                                color: .black.opacity(0.07),
                                radius: 5
                            )
                    }

                    // Fast Facts

                    VStack(alignment: .leading, spacing: 12) {

                        Text("Fast Facts")
                            .font(.title2)
                            .fontWeight(.bold)

                        HStack(alignment: .top, spacing: 12) {

                            factItem(
                                title: "POPULATION",
                                value: country.population,
                                icon: "person.3.fill"
                            )

                            factItem(
                                title: "LANGUAGE",
                                value: country.language,
                                icon: "character.book.closed"
                            )

                            factItem(
                                title: "ICONIC PEAK",
                                value: country.iconicPeak,
                                icon: "mountain.2.fill"
                            )
                        }
                        .padding(20)
                        .background(.white)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 22)
                        )
                        .shadow(
                            color: .black.opacity(0.08),
                            radius: 5
                        )
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 20)
            }
        }
        .background(
            Color("BG").ignoresSafeArea()
        )

        // Start Quest Button

        .safeAreaInset(edge: .bottom, spacing: 0) {

            Button {
                onStartQuest()
            } label: {

                Text("Start Quest")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                    .background(Color("DarkRed"))
                    .clipShape(Capsule())
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .background(Color("BG"))
        }

        .toolbar(.hidden, for: .navigationBar)
        .toolbar(.hidden, for: .tabBar)
    }

    // Information Item

    private func infoItem(
        title: String,
        value: String
    ) -> some View {

        VStack(alignment: .center, spacing: 8) {

            Text(title)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundStyle(.secondary)

            Text(value)
                .font(.headline)
                .fontWeight(.bold)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity, alignment: .top)
        .multilineTextAlignment(.center)
    }

    // Fast Fact

    private func factItem(
        title: String,
        value: String,
        icon: String
    ) -> some View {

        VStack(alignment: .center, spacing: 8) {

            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(Color("DarkRed"))
                .frame(height: factIconHeight)

            Text(title)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundStyle(.secondary)

            Text(value)
                .font(.subheadline)
                .fontWeight(.bold)
                .lineLimit(2)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity, alignment: .top)
        .multilineTextAlignment(.center)
    }

    // Section Content

    private var sectionContent: (
        title: String,
        icon: String,
        description: String
    ) {

        switch selectedTab {

        case "Culture":
            return (
                "Culture & Traditions",
                "building.classical.columns",
                country.culture
            )

        case "Clothes":
            return (
                "Traditional Clothing",
                "hanger",
                country.clothing
            )

        default:
            return (
                "Overview",
                "globe.asia.australia",
                country.description
            )
        }
    }
}

#Preview {
    NavigationStack {
        CountryDetailView(country: countries[0])
    }
}
