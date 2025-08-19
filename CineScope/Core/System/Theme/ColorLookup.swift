//
//  ColorLookup.swift
//  CineScope
//
//  Created by Agah Ozdemir on 14.08.2025.
//

import UIKit

@inline(__always)
func color(in catalog: String, _ name: String, traits: UITraitCollection? = nil) -> UIColor? {
    let bundle = Bundle.main

    if let c = UIColor(named: "\(catalog)/\(name)", in: bundle, compatibleWith: traits) {
        return c
    }
    if let c = UIColor(named: name, in: bundle, compatibleWith: traits) {
        return c
    }
    return nil
}
