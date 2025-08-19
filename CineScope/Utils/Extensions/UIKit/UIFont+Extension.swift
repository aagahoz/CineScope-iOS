//
//  UIFont+Extension.swift
//  CineScope
//
//  Created by Agah Ozdemir on 11.08.2025.
//

import UIKit


extension UIFont {
    func with(weight: UIFont.Weight) -> UIFont {
        let descriptor = fontDescriptor.addingAttributes([.traits: [UIFontDescriptor.TraitKey.weight: weight]])
        return UIFont(descriptor: descriptor, size: pointSize)
    }
}

