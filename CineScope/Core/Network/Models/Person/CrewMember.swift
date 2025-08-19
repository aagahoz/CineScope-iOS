//
//  CrewMember.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import Foundation

// MARK: - Crew Member

struct CrewMember: Codable {
    let base: PersonBase
    let department: String?
    let job: String?
    let creditId: String?

    init(from decoder: Decoder) throws {
        self.base = try PersonBase(from: decoder)
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.department = try container.decodeIfPresent(String.self, forKey: .department)
        self.job = try container.decodeIfPresent(String.self, forKey: .job)
        self.creditId = try container.decodeIfPresent(String.self, forKey: .creditId)
    }
}
