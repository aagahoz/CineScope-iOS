//
//  String+Utils.swift
//  CineScope
//
//  Created by Agah Ozdemir on 11.08.2025.
//

import Foundation

extension String {
    var trimmed: String { trimmingCharacters(in: .whitespacesAndNewlines) }
    var trimmedNonEmpty: String? {
        let t = trimmed
        return t.isEmpty ? nil : t
    }
    func nonEmptyOr(_ fallback: String) -> String {
        trimmedNonEmpty ?? fallback
    }
}


extension String {
    // "yyyy-MM-dd" -> "Feb 15, 1955" gibi
    var yyyyMMddToLongDate: String? {
        let inFmt = DateFormatter()
        inFmt.dateFormat = "yyyy-MM-dd"
        inFmt.locale = Locale(identifier: "en_US_POSIX")

        let outFmt = DateFormatter()
        outFmt.dateStyle = .medium

        if let d = inFmt.date(from: self) { return outFmt.string(from: d) }
        return nil
    }
}
