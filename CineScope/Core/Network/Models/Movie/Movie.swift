//
//  MovieModel.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import Foundation

// MARK: - API response root
struct MovieResponse: Codable {
    let page: Int
    let results: [Movie]
    let totalPages: Int
    let totalResults: Int
}

// MARK: - Movie object
struct Movie: Codable {
    let id: Int
    let title: String
    let originalTitle: String
    let overview: String
    let releaseDate: String
    let posterPath: String?
    let backdropPath: String?
    let voteAverage: Double
    let voteCount: Int
    let popularity: Double
    let genreIds: [Int]
    let adult: Bool
    let originalLanguage: String
    let video: Bool
}

// MARK: - Image URL helpers
extension Movie {
    var posterURL: URL? {
        TMDBNetworkManager.makeImageURL(path: posterPath, size: .w780)
    }

    var backdropURL: URL? {
        TMDBNetworkManager.makeImageURL(path: backdropPath, size: .w780)
    }

    var thumbnailURL: URL? {
        TMDBNetworkManager.makeImageURL(path: posterPath, size: .w185)
    }
}
