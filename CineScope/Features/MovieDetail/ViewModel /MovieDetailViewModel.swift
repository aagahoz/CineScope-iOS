//
//  MovieDetailViewModel.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import UIKit

final class MovieDetailViewModel {

    let movieID: Int
    private(set) var currentDetail: MovieDetail?
    private let service: MovieDetailServiceProtocol

    var onDetailStateChange: ((ViewState<MovieDetail>) -> Void)?
    var onRecommendedStateChange: ((ViewState<[MovieRecommendation]>) -> Void)?
    var didTapRecommendedMovie: ((Int) -> Void)?
    var didTapCastMember: ((Int) -> Void)?
    var onCastStateChange: ((ViewState<[CastMember]>) -> Void)?
    var onTrailerKeyChange: ((String?) -> Void)?

    init(
        movieID: Int,
        service: MovieDetailServiceProtocol = TMDBNetworkManager.shared
    ) {
        self.movieID = movieID
        self.service = service
    }

    func fetchMovieDetail() {
        onDetailStateChange?(.loading)
        Task { [weak self] in
            guard let self else { return }
            do {
                let detail = try await service.getMovieDetail(movieID: movieID, language: .preferredThenEnglish)
                self.currentDetail = detail
                self.onDetailStateChange?(.success(detail))
                await fetchTrailerKey()
            } catch {
                ToastManager.shared.show(error: error, position: .bottom)
                self.onDetailStateChange?(.error("Failed to fetch movie detail."))
                self.onTrailerKeyChange?(nil)
            }
        }
    }

    func fetchRecommendedMovies() {
        onRecommendedStateChange?(.loading)
        Task {
            do {
                let response = try await service.getMovieRecommendations(movieID: movieID, page: 1)
                response.results.isEmpty
                ? onRecommendedStateChange?(.empty)
                : onRecommendedStateChange?(.success(response.results))
            } catch {
                ToastManager.shared.show(error: error, position: .bottom)
                onRecommendedStateChange?(.error("Failed to fetch recommendations."))
            }
        }
    }

    func fetchMovieCredits() {
        onCastStateChange?(.loading)
        Task {
            do {
                let credits = try await service.getMovieCredits(movieID: movieID)
                if let cast = credits.cast, !cast.isEmpty {
                    onCastStateChange?(.success(cast))
                } else {
                    onCastStateChange?(.empty)
                }
            } catch {
                ToastManager.shared.show(error: error, position: .bottom)
                onCastStateChange?(.error("Failed to fetch cast."))
            }
        }
    }

    @MainActor
    private func fetchTrailerKey() async {
        do {
            let response = try await service.getMovieVideos(movieID: movieID, language: .preferredThenEnglish)
            let key = response.results.firstYouTubeTrailer?.key
            onTrailerKeyChange?(key)
        } catch {
            ToastManager.shared.show(error: error, position: .bottom)
            onTrailerKeyChange?(nil)
        }
    }
}
