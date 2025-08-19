//
//  ThemeOption.swift
//  CineScopeApp
//
//  Created by Agah Ozdemir on 8.08.2025.
//

import UIKit

enum AppTheme: Int, CaseIterable {
    case system = 0
    case light
    case dark

    var displayName: String {
        switch self {
            case .system: return L.Settings.themeOptionSystem
            case .light: return L.Settings.themeOptionLight
            case .dark: return L.Settings.themeOptionDark
        }
    }

    var interfaceStyle: UIUserInterfaceStyle {
        switch self {
            case .system: return .unspecified
            case .light: return .light
            case .dark: return .dark
        }
    }
}
