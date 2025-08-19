//
//  TMDBNetworkManager+MovieService.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import Foundation

extension TMDBNetworkManager: MovieServiceProtocol {
    func getPopularMovies(page: Int = 1) async throws -> MovieResponse {
        try await request(endpoint: "/movie/popular", queryItems: [
            "page": "\(page)"
        ])
    }
}
