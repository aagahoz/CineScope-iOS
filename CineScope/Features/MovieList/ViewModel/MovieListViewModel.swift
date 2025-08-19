//
//  MovieListViewModel.swift
//  CineScope
//
//  Created by Agah Ozdemir on 1.08.2025.
//

import Foundation

// MARK: - MovieListViewModel

final class MovieListViewModel {

    // MARK: - Outputs
    var onStateChange: ((ViewState<[MovieListCellViewModel]>) -> Void)?
    var onFavoriteChangedAtIndex: ((Int) -> Void)?
    var onShowDetail: ((Int) -> Void)?

    // MARK: - Dependencies
    private let movieService: MovieServiceProtocol
    private let favoriteManager: FavoriteManagerProtocol

    // MARK: - State
    private var movies: [Movie] = []
    private var currentPage = 1
    private var totalPages = 1
    private var isFetching = false
    var count: Int { movies.count }

    // MARK: - Init
    init(
        movieService: MovieServiceProtocol = TMDBNetworkManager.shared,
        favoriteManager: FavoriteManagerProtocol = FavoriteManager.shared
    ) {
        self.movieService = movieService
        self.favoriteManager = favoriteManager

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleFavoriteToggled(_:)),
            name: .favoriteToggled,
            object: nil
        )
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleFavoritesDidChange),
            name: .favoritesDidChange,
            object: nil
        )
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    // MARK: - Public
    func fetchMovies() {
        guard shouldFetchMore else { return }
        isFetching = true

        if currentPage == 1 {
            onStateChange?(.loading)
        }

        Task { await loadMovies() }
    }

    func selectMovie(at index: Int) {
        guard let movieID = movieID(at: index) else { return }
        onShowDetail?(movieID)
    }

    func toggleFavorite(at index: Int) {
        guard let movie = movie(at: index) else { return }

        if favoriteManager.isFavorite(movie.id) {
            favoriteManager.removeFavorite(id: movie.id)
            ToastManager.shared.show(
                message: "Removed from Favorites",
                type: .warning,
                duration: .short,
                position: .top
            )
        } else {
            favoriteManager.addFavorite(movie: movie)
            ToastManager.shared.show(
                message: "Added to Favorites",
                type: .success,
                duration: .short,
                position: .top
            )
        }

    }

    func cellViewModel(at index: Int) -> MovieListCellViewModel {
        let movie = movies[index]
        return makeCellViewModel(from: movie)
    }
    
    func cellViewModel(atExactIndex index: Int) -> MovieListCellViewModel {
        // index’in geçerli olduğundan emin olmak, yoksa crash etmemek için guard
        let safeIndex = max(0, min(index, movies.count - 1))
        return makeCellViewModel(from: movies[safeIndex])
    }

    // MARK: - Private
    @MainActor
    private func loadMovies() async {
        defer { isFetching = false }

        do {
            let response = try await movieService.getPopularMovies(page: currentPage)
            movies += response.results
            totalPages = response.totalPages
            currentPage += 1

            let vms = movies.map(makeCellViewModel)
            vms.isEmpty ? onStateChange?(.empty) : onStateChange?(.success(vms))

        } catch {
            ToastManager.shared.show(error: error, position: .bottom)
            onStateChange?(.error("Failed to load movies."))
        }
    }

    private func makeCellViewModel(from movie: Movie) -> MovieListCellViewModel {
        MovieListCellViewModel(
            id: movie.id,
            title: movie.title,
            posterURL: movie.posterURL,
            isFavorite: favoriteManager.isFavorite(movie.id),
            releaseDate: movie.releaseDate.toShortMonthYearFormat(),
            voteAverage: movie.voteAverage,
            voteCount: movie.voteCount,
            popularity: movie.popularity,
            favoritedAt: Date()
        )
    }

    private func movie(at index: Int) -> Movie? {
        guard movies.indices.contains(index) else { return nil }
        return movies[index]
    }

    func movieID(at index: Int) -> Int? {
        movie(at: index)?.id
    }

    private var shouldFetchMore: Bool {
        !isFetching && currentPage <= totalPages
    }

    // MARK: - Notifications
    @objc private func handleFavoriteToggled(_ note: Notification) {
        guard
            let id = note.userInfo?["id"] as? Int
        else { return }

        if let idx = movies.firstIndex(where: { $0.id == id }) {
            onFavoriteChangedAtIndex?(idx)
        }
    }

    @objc private func handleFavoritesDidChange() {
        let vms = movies.map(makeCellViewModel)
        vms.isEmpty ? onStateChange?(.empty) : onStateChange?(.success(vms))
    }
}
