//
//  CountryMeta.swift
//  CineScope
//
//  Created by Agah Ozdemir on 6.08.2025.
//

import Foundation

enum CountryMeta {
    static let flags: [String: String] = [
        "US": "🇺🇸",
        "GB": "🇬🇧",
        "FR": "🇫🇷",
        "DE": "🇩🇪",
        "IT": "🇮🇹",
        "ES": "🇪🇸",
        "JP": "🇯🇵",
        "KR": "🇰🇷",
        "CN": "🇨🇳",
        "IN": "🇮🇳",
        "CA": "🇨🇦",
        "BR": "🇧🇷",
        "AU": "🇦🇺",
        "TR": "🇹🇷",
        "RU": "🇷🇺",
        "MX": "🇲🇽",
        "SE": "🇸🇪",
        "NL": "🇳🇱",
        "BE": "🇧🇪",
        "AR": "🇦🇷",
        // Devamı gerektiğinde eklenebilir
    ]

    static func flag(for countryCode: String) -> String {
        return flags[countryCode] ?? "🌍"
    }
}

