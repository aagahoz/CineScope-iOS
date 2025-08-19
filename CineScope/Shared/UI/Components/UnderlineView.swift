//
//  UnderlineView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import UIKit

final class UnderlineView: UIView {

    // MARK: - Init

    init(height: CGFloat = 1.0, color: UIColor = .separator) {
        super.init(frame: .zero)
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = color

        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: height)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
