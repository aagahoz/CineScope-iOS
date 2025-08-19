//
//  MovieCollection.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import Foundation

struct MovieCollection: Codable {
    let id: Int
    let name: String
    let posterPath: String?
    let backdropPath: String?
}
