//
//  CastMember.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import Foundation

// MARK: - Cast Member

struct CastMember: Codable {
    let base: PersonBase
    let castId: Int?
    let character: String?
    let creditId: String?
    let order: Int?

    init(from decoder: Decoder) throws {
        self.base = try PersonBase(from: decoder)
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.castId = try container.decodeIfPresent(Int.self, forKey: .castId)
        self.character = try container.decodeIfPresent(String.self, forKey: .character)
        self.creditId = try container.decodeIfPresent(String.self, forKey: .creditId)
        self.order = try container.decodeIfPresent(Int.self, forKey: .order)
    }
}
