//
//  TMDBLanguage.swift
//  CineScope
//
//  Created by Agah Ozdemir on 13.08.2025.
//

import Foundation

enum TMDBLanguageStrategy {
    case automatic
    case explicit(String)
    case preferredThenEnglish
}

enum TMDBLanguage {
    static var current: String { AppLanguageManager.shared.apiLanguageQuery }  // örn "tr-TR"
    static let english = "en-US"
}
