//
//  HairlineDivider.swift
//  CineScope
//
//  Created by Agah Ozdemir on 11.08.2025.
//

import UIKit

final class HairlineDivider: UIView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = PersonDetailPalette.hairline.withAlphaComponent(0.6)
        translatesAutoresizingMaskIntoConstraints = false
        heightAnchor.constraint(equalToConstant: 0.5 / UIScreen.main.scale).isActive = true
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
}
