//
//  MovieServiceProtocol.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import Foundation

protocol MovieServiceProtocol {
    func getPopularMovies(page: Int) async throws -> MovieResponse
}
