//
//  PersonSearchItem.swift
//  CineScope
//
//  Created by Agah Ozdemir on 12.08.2025.
//

import Foundation

struct PersonSearchItem: Codable {
    let adult: Bool
    let gender: Int?
    let id: Int
    let knownForDepartment: String?
    let name: String
    let originalName: String?
    let popularity: Double?
    let profilePath: String?
    let knownFor: [KnownForItem]?

    var profileURL: URL? {
        TMDBNetworkManager.makeImageURL(path: profilePath, size: .w185)
    }
}
