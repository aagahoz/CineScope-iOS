//
//  LanguageMeta.swift
//  CineScope
//
//  Created by Agah Ozdemir on 7.08.2025.
//

import Foundation

enum LanguageMeta {
    
    // Ülke adı → ISO Alpha-2 Code eşlemesi
    private static let countryCodeMapping: [String: String] = [
        "United States of America": "US",
        "South Korea": "KR",
        "Japan": "JP",
        "France": "FR",
        "Germany": "DE",
        "United Kingdom": "GB",
        "Canada": "CA",
        "Italy": "IT",
        "India": "IN",
        "China": "CN",
        "Russia": "RU",
        "Spain": "ES",
        "Mexico": "MX",
        "Australia": "AU",
        "Brazil": "BR",
        "Turkey": "TR"
        // Gerektikçe ekleyebilirsin
    ]
    
    /// Flag emoji döner. Öncelik `isoCode` içindir. Eğer boşsa `countryName` üzerinden tahmin eder.
    static func flag(for isoCode: String?, fallback countryName: String? = nil) -> String {
        if let code = isoCode, !code.isEmpty {
            return flag(from: code)
        }

        if let name = countryName,
           let guessedCode = countryCodeMapping[name] {
            return flag(from: guessedCode)
        }

        return "🏳️" // Bilinmeyen ülke için varsayılan beyaz bayrak
    }
    
    /// ISO Alpha-2 → Emoji dönüşümü
    private static func flag(from isoCode: String) -> String {
        let base: UInt32 = 127397 // Unicode regional indicator base

        let uppercased = isoCode.uppercased()
        guard uppercased.count == 2 else { return "🏳️" }

        let scalars = uppercased.unicodeScalars.compactMap {
            UnicodeScalar(base + $0.value)
        }

        return scalars.reduce("") { $0 + String($1) }
    }
}
