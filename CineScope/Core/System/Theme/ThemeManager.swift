//
//  ThemeManager.swift
//  CineScopeApp
//
//  Created by Agah Ozdemir on 8.08.2025.
//

import UIKit

protocol ThemeManaging {
    var currentTheme: AppTheme { get set }
}

final class ThemeManager {
    static let shared = ThemeManager()

    private let themeKey = "selectedTheme"

    private init() {}

    var currentTheme: AppTheme {
        get {
            let rawValue = UserDefaults.standard.integer(forKey: themeKey)
            return AppTheme(rawValue: rawValue) ?? .system
        }
        set {
            UserDefaults.standard.set(newValue.rawValue, forKey: themeKey)
            apply(theme: newValue)
        }
    }

    func apply(theme: AppTheme) {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = windowScene.windows.first else { return }

        UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: {
            window.overrideUserInterfaceStyle = theme.interfaceStyle
        }, completion: nil)
    }

    func applySavedThemeOnLaunch() {
        apply(theme: currentTheme)
    }
}

extension ThemeManager: ThemeManaging {}
