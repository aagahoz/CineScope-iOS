//
//  MovieDetailModel.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import Foundation

struct MovieDetail: Codable {
    let id: Int
    let title: String
    let originalTitle: String
    let originalLanguage: String
    let overview: String
    let tagline: String?
    let posterPath: String?
    let backdropPath: String?
    let releaseDate: String
    let runtime: Int?
    let status: String
    let homepage: String?
    let imdbId: String?
    let voteAverage: Double
    let voteCount: Int
    let budget: Int?
    let revenue: Int?
    let genres: [Genre]
    let productionCompanies: [ProductionCompany]
    let spokenLanguages: [SpokenLanguage]

    let adult: Bool
    let belongsToCollection: MovieCollection?
    let popularity: Double?
    let video: Bool?
    let originCountry: [String]?
    let productionCountries: [ProductionCountry]?
}

extension MovieDetail {
    var posterURL: URL? {
        TMDBNetworkManager.makeImageURL(path: posterPath, size: .w500)
    }

    var backdropURL: URL? {
        TMDBNetworkManager.makeImageURL(path: backdropPath, size: .w780)
    }
}
