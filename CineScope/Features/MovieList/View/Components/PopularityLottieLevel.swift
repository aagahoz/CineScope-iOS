//
//  PopularityLottieLevel.swift
//  CineScope
//
//  Created by Agah Ozdemir on 6.08.2025.
//

import Foundation

enum PopularityLottieLevel {
    case low, trending, hot

    init(value: Double) {
        switch value {
            case ..<50: self = .low
            case 50..<150: self = .trending
            default: self = .hot
        }
    }

    var animationName: String {
        switch self {
        case .low: return "trend_down"
        case .trending: return "trend_up"
        case .hot: return "popcorn"  
        }
    }
}
