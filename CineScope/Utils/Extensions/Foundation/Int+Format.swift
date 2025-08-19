//
//  Int+Format.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import Foundation

extension Int {
    var formattedWithAbbreviation: String {
        let num = Double(self)
        let thousand = num / 1_000
        let million = num / 1_000_000
        let billion = num / 1_000_000_000

        if billion >= 1.0 {
            return String(format: "%.1fB", billion)
        } else if million >= 1.0 {
            return String(format: "%.1fM", million)
        } else if thousand >= 1.0 {
            return String(format: "%.1fK", thousand)
        } else {
            return String(self)
        }
    }
}
