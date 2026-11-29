//
//  CountryPreviewSheet.swift
//  Asia
//
//  Created by Renad on 07/06/1448 AH.
// country pop-up 


//import SwiftUI
//
//struct CountryPreviewSheet: View {
//
//    let country: Country
//    let onReadMore: () -> Void
//
//
//    var body: some View {
//
//        VStack(alignment: .leading, spacing: 12) {
//
//            // Country Image
//            Image(country.imageName)
//                .resizable()
//                .scaledToFill()
//                .frame(height: 140)
//                .frame(maxWidth: .infinity)
//                .clipped()
//                .clipShape(RoundedRectangle(cornerRadius: 15))
//
//            // Country Name
//            HStack {
//
//                Text(country.flag)
//
//                Text(country.name)
//                    .font(.title2)
//                    .fontWeight(.bold)
//
//                Spacer()
//
//                Text(country.region)
//                    .font(.caption)
//                    .foregroundStyle(.secondary)
//            }
//
//            // Description
//            Text(country.description)
//                .font(.subheadline)
//                .foregroundStyle(.black)
//                .lineLimit(2)
//
//            // Action Buttons
//            HStack {
//
//                Button {
//
//                    onReadMore()
//
//                } label: {
//
//                    Text("Read More")
//                        .frame(maxWidth: .infinity)
//                        .foregroundColor(Color(.readMoreText))
//                        .padding()
//                        .background(Color(.readMoreBG))
//                        .clipShape(Capsule())
//                }
//                .foregroundStyle(.primary)
//
//                Button {
//
//                    //connect later
//
//                } label: {
//
//                    Text("Start Quest")
//                        .fontWeight(.semibold)
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(.darkRed)
//                        .foregroundStyle(.white)
//                        .clipShape(Capsule())
//                }
//            }
//        }
//        .padding()
//    }
//}


import SwiftUI

struct CountryPreviewSheet: View {

    let country: Country
    let onReadMore: () -> Void
    var onStartQuest: () -> Void = {}

    var body: some View {

        VStack(alignment: .leading, spacing: 12) {

            Image(country.imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 140)
                .frame(maxWidth: .infinity)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 15))

            HStack {
                Text(country.flag)

                Text(country.name)
                    .font(.title2)
                    .fontWeight(.bold)

                Spacer()

                Text(country.region)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Text(country.description)
                .font(.subheadline)
                .foregroundStyle(.black)
                .lineLimit(2)

            HStack(spacing: 12) {

                Button {
                    onReadMore()
                } label: {
                    Text("Read More")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .foregroundColor(Color("DarkRed"))
                        .padding(.vertical, 14)
                        .background(.white)
                        .overlay {
                            Capsule()
                                .stroke(Color("DarkRed"), lineWidth: 1.5)
                        }
                        .clipShape(Capsule())
                }

                Button {
                    print("1 - Start Quest button pressed")
                    onStartQuest()
                } label: {
                    Text("Start Quest")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color("DarkRed"))
                        .foregroundStyle(.white)
                        .clipShape(Capsule())
                }
            }
        }
        .padding()
    }
}
