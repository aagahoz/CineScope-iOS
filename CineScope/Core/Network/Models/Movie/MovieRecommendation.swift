//
//  MovieRecommendationModel.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import Foundation

struct MovieRecommendationResponse: Codable {
    let page: Int
    let results: [MovieRecommendation]
    let totalPages: Int
    let totalResults: Int
}

struct MovieRecommendation: Codable {
    let id: Int
    let title: String
    let originalTitle: String
    let overview: String
    let posterPath: String?
    let backdropPath: String?
    let releaseDate: String?
    let voteAverage: Double
    let voteCount: Int
    let popularity: Double
    let genreIds: [Int]
    let originalLanguage: String
    let adult: Bool
    let video: Bool
}
