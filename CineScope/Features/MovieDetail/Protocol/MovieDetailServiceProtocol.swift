//
//  MovieDetailServiceProtocol.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import Foundation

protocol MovieDetailServiceProtocol {
    func getMovieDetail(movieID: Int, language: TMDBLanguageStrategy) async throws -> MovieDetail
    func getMovieCredits(movieID: Int, language: TMDBLanguageStrategy) async throws -> MovieCredits
    func getMovieRecommendations(movieID: Int, page: Int, language: TMDBLanguageStrategy) async throws -> MovieRecommendationResponse
    func getMovieVideos(movieID: Int, language: TMDBLanguageStrategy) async throws -> MovieVideosResponse
}

extension MovieDetailServiceProtocol {
    func getMovieDetail(movieID: Int) async throws -> MovieDetail {
        try await getMovieDetail(movieID: movieID, language: .automatic)
    }
    func getMovieCredits(movieID: Int) async throws -> MovieCredits {
        try await getMovieCredits(movieID: movieID, language: .automatic)
    }
    func getMovieRecommendations(movieID: Int, page: Int = 1) async throws -> MovieRecommendationResponse {
        try await getMovieRecommendations(movieID: movieID, page: page, language: .automatic)
    }
    func getMovieVideos(movieID: Int) async throws -> MovieVideosResponse {
        try await getMovieVideos(movieID: movieID, language: .automatic)
    }
}
