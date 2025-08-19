//
//  KnownForItem.swift
//  CineScope
//
//  Created by Agah Ozdemir on 12.08.2025.
//

import Foundation

struct KnownForItem: Codable {
    // Ortak alanlar
    let id: Int
    let mediaType: String?
    let posterPath: String?
    let backdropPath: String?
    let overview: String?
    let originalLanguage: String?
    let popularity: Double?
    let genreIds: [Int]?
    let video: Bool?

    let title: String?
    let originalTitle: String?
    let releaseDate: String?
    let voteAverage: Double?
    let voteCount: Int?

    let name: String?
    let originalName: String?
    let firstAirDate: String?
    let originCountry: [String]?

    enum CodingKeys: String, CodingKey {
        case id
        case mediaType = "media_type"
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case overview
        case originalLanguage = "original_language"
        case popularity
        case genreIds = "genre_ids"
        case video

        case title
        case originalTitle = "original_title"
        case releaseDate = "release_date"
        case voteAverage = "vote_average"
        case voteCount = "vote_count"

        case name
        case originalName = "original_name"
        case firstAirDate = "first_air_date"
        case originCountry = "origin_country"
    }

    var displayTitle: String {
        title ?? name ?? ""
    }

    var posterURL: URL? {
        TMDBNetworkManager.makeImageURL(path: posterPath, size: .w154)
    }

    var backdropURL: URL? {
        TMDBNetworkManager.makeImageURL(path: backdropPath, size: .w342)
    }
}
