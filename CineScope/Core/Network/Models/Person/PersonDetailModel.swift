//
//  PersonDetailModel.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import Foundation

// MARK: - Person Detail

struct PersonDetail: Codable {
    let base: PersonBase
    let adult: Bool?
    let alsoKnownAs: [String]?
    let biography: String?
    let birthday: String?
    let deathday: String?
    let homepage: String?
    let imdbId: String?
    let placeOfBirth: String?

    init(from decoder: Decoder) throws {
        self.base = try PersonBase(from: decoder)
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.adult = try container.decodeIfPresent(Bool.self, forKey: .adult)
        self.alsoKnownAs = try container.decodeIfPresent([String].self, forKey: .alsoKnownAs)
        self.biography = try container.decodeIfPresent(String.self, forKey: .biography)
        self.birthday = try container.decodeIfPresent(String.self, forKey: .birthday)
        self.deathday = try container.decodeIfPresent(String.self, forKey: .deathday)
        self.homepage = try container.decodeIfPresent(String.self, forKey: .homepage)
        self.imdbId = try container.decodeIfPresent(String.self, forKey: .imdbId)
        self.placeOfBirth = try container.decodeIfPresent(String.self, forKey: .placeOfBirth)
    }
}
