//
//  MovieListCellViewModel.swift
//  CineScope
//
//  Created by Agah Ozdemir on 1.08.2025.
//

import Foundation

struct MovieListCellViewModel {
    let id: Int
    let title: String
    let posterURL: URL?
    var isFavorite: Bool
    let releaseDate: String?
    let voteAverage: Double
    let voteCount: Int
    var formattedVoteAverage: String { "⭐ \(voteAverage.rounded(toPlaces: 1))" }
    let popularity: Double?
    let favoritedAt: Date?
}
