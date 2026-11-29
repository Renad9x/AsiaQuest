//
//  Country.swift
//  Asia
//
//  Created by Renad on 07/06/1448 AH.
//  Model



import SwiftUI
import MapKit

struct Country: Identifiable, Hashable {

    let id = UUID()

    let name: String
    let flag: String
    let capital: String
    let region: String

    let latitude: Double
    let longitude: Double

    let imageName: String

    let description: String
    let culture: String
    let clothing: String

    // Fast Facts
    let population: String
    let language: String
    let iconicPeak: String
    let currency: String

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(
            latitude: latitude,
            longitude: longitude
        )
    }
}
