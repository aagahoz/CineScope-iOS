//
//  MovieVideoModel.swift
//  CineScope
//
//  Created by Agah Ozdemir on 12.08.2025.
//

import Foundation

struct MovieVideosResponse: Decodable {
    let id: Int
    let results: [MovieVideo]
}

struct MovieVideo: Decodable {
    let name: String
    let key: String
    let site: String
    let size: Int?
    let type: String
    let official: Bool?
    let publishedAt: String?
    let id: String
}

extension Array where Element == MovieVideo {
    var firstYouTubeTrailer: MovieVideo? {
        let youtube = self.filter { $0.site.lowercased() == "youtube" }
        return youtube.first(where: { $0.type.lowercased() == "trailer" }) ?? youtube.first
    }
}
