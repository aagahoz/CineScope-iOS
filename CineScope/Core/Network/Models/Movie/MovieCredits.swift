//
//  MovieCreditsModel.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import Foundation

// MARK: - Credits Wrapper

struct MovieCredits: Codable {
    let id: Int?
    let cast: [CastMember]?
    let crew: [CrewMember]?
}
