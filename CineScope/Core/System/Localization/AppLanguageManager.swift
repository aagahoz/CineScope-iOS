//
//  AppLanguageManager.swift
//  CineScopeApp
//
//  Created by Agah Ozdemir on 7.08.2025.
//

import Foundation

protocol AppLanguageManaging {
    var currentLanguage: AppLanguage { get set }
}

final class AppLanguageManager {
    static let shared = AppLanguageManager()

    private let userDefaultsKey = "selectedLanguage"
    
    private init() {
            detectSystemLanguageIfNeeded()
    }
    
    var currentLanguage: AppLanguage {
        get {
            if let raw = UserDefaults.standard.string(forKey: userDefaultsKey),
               let lang = AppLanguage(rawValue: raw) {
                return lang
            }
            return .english
        }
        set {
            UserDefaults.standard.set(newValue.rawValue, forKey: userDefaultsKey)
            apply()
        }
    }
    
    private func detectSystemLanguageIfNeeded() {
        let isLanguageAlreadySet = UserDefaults.standard.string(forKey: userDefaultsKey) != nil
        guard !isLanguageAlreadySet else { return }

        let systemLangCode = Locale.preferredLanguages.first ?? "en"

        if systemLangCode.starts(with: "tr") {
            currentLanguage = .turkish
        } else {
            currentLanguage = .english
        }
    }

    func apply() {
        // Locale ayarlarını güncelle
        let localeID = currentLanguage.locale.identifier
        UserDefaults.standard.set([localeID], forKey: "AppleLanguages")
        UserDefaults.standard.synchronize()
    }

    var apiLanguageQuery: String {
        return currentLanguage.rawValue
    }

    var locale: Locale {
        return currentLanguage.locale
    }
}

extension AppLanguageManager: AppLanguageManaging {}
