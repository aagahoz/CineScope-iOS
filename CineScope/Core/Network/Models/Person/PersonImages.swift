//
//  PersonImages.swift
//  CineScope
//
//  Created by Agah Ozdemir on 11.08.2025.
//

import Foundation

struct PersonImagesResponse: Decodable {
    let id: Int
    let profiles: [PersonImage]
}

struct PersonImage: Decodable {
    let aspectRatio: CGFloat
    let height: Int
    let iso639_1: String?
    let filePath: String
    let voteAverage: Double
    let voteCount: Int
    let width: Int
}
