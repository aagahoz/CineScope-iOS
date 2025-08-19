//
//  ToastType.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import UIKit

enum ToastType {
    case success
    case error
    case warning
    case info

    var backgroundColor: UIColor {
        switch self {
        case .success: return UIColor.systemGreen
        case .error: return UIColor.systemRed
        case .warning: return UIColor.systemOrange
        case .info: return UIColor.systemBlue
        }
    }

    var icon: UIImage? {
        let config = UIImage.SymbolConfiguration(pointSize: 18, weight: .medium)
        switch self {
        case .success: return UIImage(systemName: "checkmark.circle.fill", withConfiguration: config)
        case .error: return UIImage(systemName: "xmark.octagon.fill", withConfiguration: config)
        case .warning: return UIImage(systemName: "exclamationmark.triangle.fill", withConfiguration: config)
        case .info: return UIImage(systemName: "info.circle.fill", withConfiguration: config)
        }
    }
}
