//
//  TMDBNetworkManager+PersonDetail.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import Foundation

extension TMDBNetworkManager: PersonDetailServiceProtocol {

    func getPersonDetail(personID: Int, language: TMDBLanguageStrategy) async throws -> PersonDetail {
        switch language {
        case .preferredThenEnglish:
            return try await requestWithEnglishFallback(
                endpoint: "/person/\(personID)",
                isContentInsufficient: { (model: PersonDetail) in
                    let bio = model.biography?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
                    return bio.isEmpty
                }
            )
        default:
            return try await request(endpoint: "/person/\(personID)", languageStrategy: language)
        }
    }

    func getPersonImages(personID: Int, language: TMDBLanguageStrategy) async throws -> PersonImagesResponse {
        try await request(endpoint: "/person/\(personID)/images", languageStrategy: language)
    }
}
