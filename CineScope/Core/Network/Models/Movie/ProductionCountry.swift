//
//  ProductionCountry.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import Foundation

struct ProductionCountry: Codable {
    let iso3166_1: String?
    let name: String?

    enum CodingKeys: String, CodingKey {
        case iso3166_1 = "iso_3166_1"
        case name
    }
}
