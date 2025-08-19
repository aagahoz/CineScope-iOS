//
//  SearchServiceProtocol.swift
//  CineScope
//
//  Created by Agah Ozdemir on 12.08.2025.
//

import Foundation

enum SearchScope: Int { case movies = 0, people = 1 }

protocol SearchServiceProtocol {
    func searchMovies(query: String, page: Int) async throws -> MovieResponse
    func searchPeople(query: String, page: Int) async throws -> PersonSearchResponse
}
