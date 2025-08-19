//
//  Bundle+Keys.swift
//  CineScope
//
//  Created by Agah Ozdemir on 9.08.2025.
//

import Foundation

extension Bundle {
    var tmdbAPIKey: String {
        guard let key = object(forInfoDictionaryKey: "TMDB_API_KEY") as? String,
              !key.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            assertionFailure("TMDB_API_KEY Info.plist içinde bulunamadı ya da boş.")
            return ""
        }
        return key
    }
}
