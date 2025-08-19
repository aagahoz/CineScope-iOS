//
//  ToastPosition.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import UIKit

enum ToastPosition {
    case top
    case bottom

    var verticalOffset: CGFloat {
        switch self {
        case .top: return 32
        case .bottom: return -32
        }
    }
}
