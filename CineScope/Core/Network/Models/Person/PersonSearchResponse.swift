//
//  PersonSearchResponse.swift
//  CineScope
//
//  Created by Agah Ozdemir on 12.08.2025.
//

import Foundation

struct PersonSearchResponse: Codable {
    let page: Int
    let results: [PersonSearchItem]
    let totalPages: Int
    let totalResults: Int
}
