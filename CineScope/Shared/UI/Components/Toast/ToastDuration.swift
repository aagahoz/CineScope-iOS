//
//  ToastDuration.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import UIKit

enum ToastDuration {
    case short      // 2 saniye
    case medium     // 3.5 saniye
    case long       // 5 saniye
    case custom(TimeInterval)
    case persistent // Kapatılana kadar kalır

    var timeInterval: TimeInterval? {
        switch self {
        case .short:
            return 2
        case .medium:
            return 3.5
        case .long:
            return 5
        case .custom(let value):
            return value
        case .persistent:
            return nil
        }
    }
}
