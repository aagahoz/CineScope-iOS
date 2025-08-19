//
//  PersonBase.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import Foundation

// MARK: - Base Model

struct PersonBase: Codable {
    let id: Int?
    let name: String?
    let originalName: String?
    let profilePath: String?
    let knownForDepartment: String?
    let gender: Int?
    let popularity: Double?
}

extension PersonBase {
    var profileImageURL: URL? {
        TMDBNetworkManager.makeImageURL(path: profilePath, size: .w185)
    }
}
