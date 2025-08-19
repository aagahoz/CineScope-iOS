//
//  AppLanguage.swift
//  CineScopeApp
//
//  Created by Agah Ozdemir on 7.08.2025.
//

import Foundation

enum AppLanguage: String, CaseIterable {
    case english = "en-US"
    case turkish = "tr-TR"

    var locale: Locale {
        switch self {
            case .english: return Locale(identifier: "en_US")
            case .turkish: return Locale(identifier: "tr_TR")
        }
    }

    var displayName: String {
        switch self {
            case .english: return L.Settings.languageOptionEnglish
            case .turkish: return L.Settings.languageOptionTurkish
        }
    }
}
