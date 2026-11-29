//
//  HomeView.swift
//  Asia
//
//  Created by Renad on 07/06/1448 AH.
// home page

//import SwiftUI
//import MapKit
//
//struct HomeView: View {
//
//    @State private var searchText = ""
//    @State private var navigationPath = NavigationPath()
//    @State private var selectedRegion = "All"
//    @State private var selectedCountry: Country?
//
//    @State private var cameraPosition =
//        MapCameraPosition.region(
//            MKCoordinateRegion(
//                center: CLLocationCoordinate2D(
//                    latitude: 30,
//                    longitude: 105
//                ),
//                span: MKCoordinateSpan(
//                    latitudeDelta: 65,
//                    longitudeDelta: 75
//                )
//            )
//        )
//    //باوند للكاميرا عشان ماتطلع خريطة العالم كلها
////    @State private var cameraBounds = MapCameraBounds(
////        centerCoordinateBounds: MKCoordinateRegion(
////            center: CLLocationCoordinate2D(latitude: 30, longitude: 105),
////            span: MKCoordinateSpan(latitudeDelta: 60, longitudeDelta: 70)
////        ),
////        minimumDistance: 100000,
////        maximumDistance: 15000000
////    )
//
//    // Regions
//
//    let regions = [
//        "All",
//        "East Asia",
//        "Southeast Asia",
//        "South Asia",
//        "Central Asia",
//        "West Asia"
//    ]
//
//    // Filter Countries
//
//    var filteredCountries: [Country] {
//        countries.filter { country in
//            let matchesRegion =
//                selectedRegion == "All" ||
//                country.region == selectedRegion
//
//            let matchesSearch =
//                searchText.isEmpty ||
//                country.name.localizedCaseInsensitiveContains(searchText)
//
//            return matchesRegion && matchesSearch
//        }
//    }
//
//
//    var body: some View {
//        NavigationStack(path: $navigationPath) {
//            ZStack {
//                // map
//                Map(position: $cameraPosition) {
//                    ForEach(filteredCountries) { country in
//                        Annotation(
//                            country.name,
//                            coordinate: country.coordinate
//                        ) {
//                            Button {
//                                selectedCountry = country
//                            } label: {
//                                Image("pointer")
//                                    .resizable()
//                                    .scaledToFit()
//                                    .frame(width: 38, height: 38)                            }
//                        }
//                    }
//                }
//                .mapStyle(.standard(elevation: .flat)) // نوع الخريطة مافيه تفاصيل كثيرة
//                .ignoresSafeArea()
//
//                VStack {
//                    // Title & Profile
//                    HStack {
//                        VStack(alignment: .leading) {
//                            Text("Asia Quest")
//                                .font(.title2)
//                                .fontWeight(.bold)
//                        }
//                    }
//                    .padding(.horizontal)
//
//                    // Search
//                    HStack {
//                        Image(systemName: "magnifyingglass")
//
//                        TextField(
//                            "Search countries...",
//                            text: $searchText
//                        )
//                    }
//                    .padding(12)
//                    .background(Color(.systemBackground).opacity(0.7)) // عشان السيرش يصير شفاف
//                    .clipShape(RoundedRectangle(cornerRadius: 15))
//                    .padding(.horizontal)
//
//
//                    // Region Filters (seg)
////                    ScrollView(.horizontal, showsIndicators: false) {
////                        Picker("Regions", selection: $selectedRegion) {
////                            ForEach(regions, id: \.self) { region in
////                                Text(region).tag(region)
////
////                            }
////                        }
////                        .pickerStyle(.segmented)
////                        //.padding(.horizontal)
////                        //.padding(.vertical, 5)
////
////                    }
//
//
//                    // Region Filters
//                    ScrollView(.horizontal, showsIndicators: false) {
//                        HStack(spacing: 10) {
//                            ForEach(regions, id: \.self) { region in
//                                Button {
//                                    selectedRegion = region
//                                } label: {
//                                    Text(region)
//                                        .font(.subheadline)
//                                        .fontWeight(.medium)
//                                        .padding(.horizontal, 16)
//                                        .padding(.vertical, 9)
//                                        .background(
//                                            selectedRegion == region
//                                            ? Color("DarkRed")
//                                            : Color(.systemBackground).opacity(0.8)
//                                        )
//                                        .foregroundStyle(
//                                            selectedRegion == region
//                                            ? .white
//                                            : .primary
//                                        )
//                                        .clipShape(Capsule())
//                                }
//                                .buttonStyle(.plain)
//                            }
//                        }
//                        .padding(.horizontal)
//                    }
//
//                    Spacer()
//                }
//            }
//            .toolbar(.hidden, for: .navigationBar)
//
//            // 3. Country Preview Sheet
//            .sheet(item: $selectedCountry) { country in
//                CountryPreviewSheet(
//                    country: country,
//                    onReadMore: {
//                        selectedCountry = nil
//                        navigationPath.append(country)
//                    }
//                )
//                .presentationDetents([.medium, .large])
//                .presentationDragIndicator(.visible)
//                .presentationBackground(Color("BG"))
//            }
//
//            // 4. Navigate to Country Detail Page
//            .navigationDestination(for: Country.self) { country in
//                CountryDetailView(country: country)
//            }
//        }
//    }
//}
//
//#Preview {
//    HomeView()
//}

//--------------------------------------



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

    // Sends the selected country to ContentView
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

                    // Header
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

                    // Region Filters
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

            // Country Preview Sheet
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

            // Country Details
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
