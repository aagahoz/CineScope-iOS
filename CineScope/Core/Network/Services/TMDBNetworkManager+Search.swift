//
//  TMDBNetworkManager+Search.swift
//  CineScope
//
//  Created by Agah Ozdemir on 12.08.2025.
//

import Foundation

extension TMDBNetworkManager: SearchServiceProtocol {

    func searchMovies(query: String, page: Int) async throws -> MovieResponse {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        return try await request(
            endpoint: "/search/movie",
            queryItems: [
                "query": q,
                "include_adult": "false",
                "page": String(max(1, page))
            ]
        )
    }

    func searchPeople(query: String, page: Int) async throws -> PersonSearchResponse {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        return try await request(
            endpoint: "/search/person",
            queryItems: [
                "query": q,
                "include_adult": "false",
                "page": String(max(1, page))
            ]
        )
    }
}
