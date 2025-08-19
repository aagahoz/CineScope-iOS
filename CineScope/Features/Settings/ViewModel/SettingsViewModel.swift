//
//  SettingsViewModel.swift
//  CineScope
//
//  Created by Agah Ozdemir on 12.08.2025.
//

import Foundation

// MARK: - Protocols

//protocol ThemeManaging {
//    var currentTheme: AppTheme { get set }
//}
//
//protocol AppLanguageManaging {
//    var currentLanguage: AppLanguage { get set }
//}

// MARK: - ViewModel

final class SettingsViewModel {

    // MARK: - Dependencies
    private var themeManager: ThemeManaging
    private var languageManager: AppLanguageManaging

    // MARK: - Public Data Sources
    let themes: [AppTheme] = AppTheme.allCases
    let languages: [AppLanguage] = AppLanguage.allCases

    // MARK: - Outputs (UI callbacks)
    var onThemeChanged: ((AppTheme) -> Void)?
    var onLanguageChanged: ((AppLanguage) -> Void)?

    // MARK: - State
    var selectedTheme: AppTheme {
        didSet {
            guard oldValue != selectedTheme else { return }
            themeManager.currentTheme = selectedTheme
            onThemeChanged?(selectedTheme)
        }
    }

    var selectedLanguage: AppLanguage {
        didSet {
            guard oldValue != selectedLanguage else { return }
            languageManager.currentLanguage = selectedLanguage
            onLanguageChanged?(selectedLanguage)
        }
    }

    // MARK: - Init
    init(
        themeManager: ThemeManaging = ThemeManager.shared,
        languageManager: AppLanguageManaging = AppLanguageManager.shared
    ) {
        self.themeManager = themeManager
        self.languageManager = languageManager
        self.selectedTheme = themeManager.currentTheme
        self.selectedLanguage = languageManager.currentLanguage
    }
}

// MARK: - Theme actions
extension SettingsViewModel {
    func selectTheme(at index: Int) {
        guard themes.indices.contains(index) else { return }
        selectedTheme = themes[index]
    }

    func isThemeSelected(at index: Int) -> Bool {
        guard themes.indices.contains(index) else { return false }
        return selectedTheme == themes[index]
    }
}

// MARK: - Language actions
extension SettingsViewModel {
    func selectLanguage(at index: Int) {
        guard languages.indices.contains(index) else { return }
        selectedLanguage = languages[index]
    }

    func isLanguageSelected(at index: Int) -> Bool {
        guard languages.indices.contains(index) else { return false }
        return selectedLanguage == languages[index]
    }
}
