//
//  StateViewType.swift
//  CineScope
//
//  Created by Agah Ozdemir on 7.08.2025.
//

import UIKit

enum StateViewType {
    case loading
    case empty(message: String, icon: UIImage?)
    case error(message: String, icon: UIImage?)

    var icon: UIImage? {
        switch self {
        case .loading:
            return nil
        case .empty(_, let icon):
            return icon ?? UIImage(systemName: "film")
        case .error(_, let icon):
            return icon ?? UIImage(systemName: "exclamationmark.triangle")
        }
    }

    var message: String? {
        switch self {
        case .loading:
            return nil
        case .empty(let message, _), .error(let message, _):
            return message
        }
    }

    var tintColor: UIColor {
        switch self {
        case .loading:
            return .clear
        case .empty:
            return .systemGray
        case .error:
            return .systemRed
        }
    }
}
