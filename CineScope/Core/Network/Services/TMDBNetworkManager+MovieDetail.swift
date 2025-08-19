//
//  TMDBNetworkManager+MovieDetail.swift  .swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import Foundation

extension TMDBNetworkManager: MovieDetailServiceProtocol {
    func getMovieDetail(movieID: Int, language: TMDBLanguageStrategy) async throws -> MovieDetail {
        switch language {
        case .preferredThenEnglish:
            return try await requestWithEnglishFallback(
                endpoint: "/movie/\(movieID)",
                isContentInsufficient: { (detail: MovieDetail) in
                    let isOverviewEmpty = detail.overview.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                    let isTaglineEmpty = detail.tagline?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ?? true
                    return isOverviewEmpty || isTaglineEmpty
                }
            )
        default:
            return try await request(endpoint: "/movie/\(movieID)", languageStrategy: language)
        }
    }

    func getMovieCredits(movieID: Int, language: TMDBLanguageStrategy) async throws -> MovieCredits {
        try await request(endpoint: "/movie/\(movieID)/credits", languageStrategy: language)
    }

    func getMovieRecommendations(movieID: Int, page: Int, language: TMDBLanguageStrategy) async throws -> MovieRecommendationResponse {
        try await request(
            endpoint: "/movie/\(movieID)/recommendations",
            queryItems: ["page": "\(page)"],
            languageStrategy: language
        )
    }

    func getMovieVideos(movieID: Int, language: TMDBLanguageStrategy) async throws -> MovieVideosResponse {
        switch language {
        case .preferredThenEnglish:
            return try await requestWithEnglishFallback(
                endpoint: "/movie/\(movieID)/videos",
                isContentInsufficient: { (resp: MovieVideosResponse) in
                    resp.results.isEmpty
                }
            )
        default:
            return try await request(
                endpoint: "/movie/\(movieID)/videos",
                languageStrategy: language
            )
        }
    }
}
