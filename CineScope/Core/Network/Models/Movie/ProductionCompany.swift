//
//  ProductionCompany.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import Foundation

struct ProductionCompany: Codable {
    let id: Int
    let name: String
    let originCountry: String
    let logoPath: String?
}
extension ProductionCompany {
    var logoURL: URL? {
        TMDBNetworkManager.makeImageURL(path: logoPath, size: .w154)
    }
}
