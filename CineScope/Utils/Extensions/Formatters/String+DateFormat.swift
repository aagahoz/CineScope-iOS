//
//  String+DateFormat.swift
//  CineScope
//
//  Created by Agah Ozdemir on 6.08.2025.
//

import Foundation

extension String {

    /// Converts a string from `"yyyy-MM-dd"` format to `"MMMM yyyy"` format.
    func toMonthYearFormat(locale: Locale = .current) -> String? {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd"
        inputFormatter.locale = Locale(identifier: "en_US_POSIX")

        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "MMMM yyyy"
        outputFormatter.locale = locale

        guard let date = inputFormatter.date(from: self) else {
            return nil
        }

        return outputFormatter.string(from: date)
    }

    /// Converts a string from `"yyyy-MM-dd"` format to `"MMM yyyy"` format. (Short month)
    func toShortMonthYearFormat(locale: Locale = .current) -> String? {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd"
        inputFormatter.locale = Locale(identifier: "en_US_POSIX")

        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "MMM yyyy" // <-- Kısaltılmış ay adı
        outputFormatter.locale = locale

        guard let date = inputFormatter.date(from: self) else {
            return nil
        }

        return outputFormatter.string(from: date)
    }

    /// Örn: "Tem 2025"
    var toShortMonthYear_TR: String? {
        return toShortMonthYearFormat(locale: Locale(identifier: "tr_TR"))
    }

    /// Örn: "Jul 2025"
    var toShortMonthYear_EN: String? {
        return toShortMonthYearFormat(locale: Locale(identifier: "en_US"))
    }
}



extension String {
    var yyyyMMddToDate: Date? {
        let df = DateFormatter()
        df.locale = Locale(identifier: "en_US_POSIX")
        df.dateFormat = "yyyy-MM-dd"
        return df.date(from: self)
    }
}
