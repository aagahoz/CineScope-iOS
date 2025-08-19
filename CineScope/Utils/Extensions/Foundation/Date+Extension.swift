//
//  Date+Extension.swift
//  CineScope
//
//  Created by Agah Ozdemir on 11.08.2025.
//

import Foundation

extension Date {
    var longStyle: String {
        let df = DateFormatter()
        df.locale = .current
        df.dateStyle = .long
        df.timeStyle = .none
        return df.string(from: self)
    }
    func age(until end: Date) -> Int? {
        Calendar.current.dateComponents([.year], from: self, to: end).year
    }
}
