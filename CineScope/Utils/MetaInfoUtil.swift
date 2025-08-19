//
//  MetaInfoUtil.swift
//  CineScope
//
//  Created by Agah Ozdemir on 6.08.2025.
//

import Foundation

enum MetaInfoUtil {

    private static let countries: [String: (flag: String, shortCode: String)] = [
        "United States of America": ("🇺🇸", "US"),
        "South Korea": ("🇰🇷", "KR"),
        "Japan": ("🇯🇵", "JP"),
        "France": ("🇫🇷", "FR"),
        "Germany": ("🇩🇪", "DE"),
        "United Kingdom": ("🇬🇧", "GB"),
        "Canada": ("🇨🇦", "CA"),
        "Italy": ("🇮🇹", "IT"),
        "India": ("🇮🇳", "IN"),
        "China": ("🇨🇳", "CN"),
        "Russia": ("🇷🇺", "RU"),
        "Spain": ("🇪🇸", "ES"),
        "Mexico": ("🇲🇽", "MX"),
        "Australia": ("🇦🇺", "AU"),
        "Brazil": ("🇧🇷", "BR"),
        "Turkey": ("🇹🇷", "TR")
    ]

    /// Yalnızca bayrak
    static func flag(for name: String?) -> String {
        guard let name = name else { return "🏳️" }
        return countries[name]?.flag ?? "🌍"
    }

    /// 🇺🇸 US gibi değer döner
    static func shortName(for name: String?, code: String?) -> String {
        if let name = name, let entry = countries[name] {
            return "\(entry.shortCode)"
        } else if let code = code {
            return code.uppercased()
        }
        return "-"
    }
}
