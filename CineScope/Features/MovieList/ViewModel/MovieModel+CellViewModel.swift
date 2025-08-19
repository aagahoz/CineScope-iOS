//
//  MovieModel+CellViewModel.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import Foundation

extension Movie {
    var cellViewModel: MovieListCellViewModel {
        MovieListCellViewModel(
            id: id,
            title: title,
            posterURL: posterURL,
            isFavorite: FavoriteManager.shared.isFavorite(id),
            releaseDate: releaseDate,
            voteAverage: voteAverage,
            voteCount: voteCount,
            popularity: popularity,
            favoritedAt: Date()
        )
    }
}

