//
//  HomeView.swift
//  Asia
//
//  Created by Renad on 07/06/1448 AH.
//  Map


import SwiftUI
import MapKit

struct HomeView: View {

    @State private var searchText = ""
    @State private var navigationPath = NavigationPath()
    @State private var selectedRegion = "All"
    @State private var selectedCountry: Country?

    @State private var cameraPosition =
        MapCameraPosition.region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(
                    latitude: 30,
                    longitude: 105
                ),
                span: MKCoordinateSpan(
                    latitudeDelta: 65,
                    longitudeDelta: 75
                )
            )
        )

    var onStartQuest: (Country) -> Void = { _ in }

    let regions = [
        "All",
        "East Asia",
        "Southeast Asia",
        "South Asia",
        "Central Asia",
        "West Asia"
    ]

    var filteredCountries: [Country] {
        countries.filter { country in

            let matchesRegion =
                selectedRegion == "All" ||
                country.region == selectedRegion

            let matchesSearch =
                searchText.isEmpty ||
                country.name.localizedCaseInsensitiveContains(searchText)

            return matchesRegion && matchesSearch
        }
    }

    var body: some View {

        NavigationStack(path: $navigationPath) {

            ZStack {

                // Map
                Map(position: $cameraPosition) {

                    ForEach(filteredCountries) { country in

                        Annotation(
                            country.name,
                            coordinate: country.coordinate
                        ) {

                            Button {
                                selectedCountry = country
                            } label: {
                                Image("pointer")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 38, height: 38)
                            }
                        }
                    }
                }
                .mapStyle(.standard(elevation: .flat))
                .ignoresSafeArea()

                VStack {

                    HStack {
                        VStack(alignment: .leading) {
                            Text("Asia Quest")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundStyle(Color("DarkRed"))
                        }

                        Spacer()
                    }
                    .frame(minHeight: 48, alignment: .leading)
                    .padding(.horizontal, 20)
                    .padding(.top, 12)
                    .padding(.bottom, 12)

                    // Search
                    HStack {
                        Image(systemName: "magnifyingglass")

                        TextField(
                            "Search countries...",
                            text: $searchText
                        )
                    }
                    .padding(12)
                    .background(
                        Color(.systemBackground).opacity(0.7)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    .padding(.horizontal)

                    ScrollView(
                        .horizontal,
                        showsIndicators: false
                    ) {

                        HStack(spacing: 10) {

                            ForEach(regions, id: \.self) { region in

                                Button {
                                    selectedRegion = region
                                } label: {

                                    Text(region)
                                        .font(.subheadline)
                                        .fontWeight(.medium)
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 9)
                                        .background(
                                            selectedRegion == region
                                            ? Color("DarkRed")
                                            : Color(.systemBackground).opacity(0.8)
                                        )
                                        .foregroundStyle(
                                            selectedRegion == region
                                            ? .white
                                            : .primary
                                        )
                                        .clipShape(Capsule())
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal)
                    }

                    Spacer()
                }
            }

            .toolbar(.hidden, for: .navigationBar)

            .sheet(item: $selectedCountry) { country in

                CountryPreviewSheet(
                    country: country,

                    onReadMore: {
                        selectedCountry = nil
                        navigationPath.append(country)
                    },

                    onStartQuest: {
                        selectedCountry = nil
                        onStartQuest(country)
                    }
                )
                .presentationDetents([.height(380)])
                .presentationDragIndicator(.visible)
                .presentationBackground(Color("BG"))
            }

            .navigationDestination(for: Country.self) { country in CountryDetailView(
                    country: country,
                    onStartQuest: {
                        navigationPath = NavigationPath()
                        onStartQuest(country)
                    }
                )
            }
        }
    }
}

#Preview {
    HomeView()
}
