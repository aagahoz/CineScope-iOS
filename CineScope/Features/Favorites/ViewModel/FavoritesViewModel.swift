//
//  FavoritesViewModel.swift
//  CineScope
//
//  Created by Agah Ozdemir on 1.08.2025.
//

import Foundation

final class FavoritesViewModel {

    enum SortOption {
        case title
        case rating
        case popularity
        case recent
        case oldest
    }

    // MARK: - Output
    var onStateChange: ((ViewState<[MovieListCellViewModel]>) -> Void)?

    // MARK: - State
    private var currentSort: SortOption = .recent

    // MARK: - Public API
    func setSort(_ option: SortOption) {
        currentSort = option
        fetchFavorites()
    }

    func fetchFavorites() {
        let items = FavoriteManager.shared.getAllFavoriteItems()

        let vms: [MovieListCellViewModel] = items.map {
            MovieListCellViewModel(
                id: $0.movie.id,
                title: $0.movie.title,
                posterURL: $0.movie.posterURL,
                isFavorite: true,
                releaseDate: $0.movie.releaseDate.toShortMonthYearFormat(),
                voteAverage: $0.movie.voteAverage,
                voteCount: $0.movie.voteCount,
                popularity: $0.movie.popularity,
                favoritedAt: $0.dateAdded
            )
        }

        let sorted: [MovieListCellViewModel]
        switch currentSort {
        case .title:
            sorted = vms.sorted { $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending }
        case .rating:
            sorted = vms.sorted { $0.voteAverage > $1.voteAverage }
        case .popularity:
            sorted = vms.sorted { ($0.popularity ?? 0.0) > ($1.popularity ?? 0.0) }
        case .recent:
            sorted = vms.sorted {
                switch ($0.favoritedAt, $1.favoritedAt) {
                case let (d1?, d2?): return d1 > d2
                case (_?, nil):      return true
                case (nil, _?):      return false
                default:             return false
                }
            }
        case .oldest:
            sorted = vms.sorted {
                switch ($0.favoritedAt, $1.favoritedAt) {
                case let (d1?, d2?): return d1 < d2
                case (nil, _?):      return false
                case (_?, nil):      return true
                default:             return false
                }
            }
        }

        sorted.isEmpty ? onStateChange?(.empty) : onStateChange?(.success(sorted))
    }

    @discardableResult
    func clearAllFavorites() -> Int {
        let deleted = FavoriteManager.shared.removeAllFavorites()
        onStateChange?(.empty)
        return deleted
    }

    // MARK: - Select
    var onShowDetail: ((Int) -> Void)?

    func selectMovie(at index: Int, in list: [MovieListCellViewModel]) {
        guard list.indices.contains(index) else { return }
        onShowDetail?(list[index].id)
    }
}
