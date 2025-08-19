//
//  Haptic.swift
//  CineScope
//
//  Created by Agah Ozdemir on 6.08.2025.
//

import UIKit

enum Haptic {
    static func feedback(style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.prepare()
        generator.impactOccurred()
    }
}
