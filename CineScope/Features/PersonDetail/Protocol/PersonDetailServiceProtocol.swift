//
//  PersonDetailServiceProtocol.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import Foundation

protocol PersonDetailServiceProtocol {
    func getPersonDetail(personID: Int, language: TMDBLanguageStrategy) async throws -> PersonDetail
    func getPersonImages(personID: Int, language: TMDBLanguageStrategy) async throws -> PersonImagesResponse
}

extension PersonDetailServiceProtocol {
    func getPersonDetail(personID: Int, language: TMDBLanguageStrategy = .automatic) async throws -> PersonDetail {
        try await getPersonDetail(personID: personID, language: language)
    }
    func getPersonImages(personID: Int, language: TMDBLanguageStrategy = .automatic) async throws -> PersonImagesResponse {
        try await getPersonImages(personID: personID, language: language)
    }
}
