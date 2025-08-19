//
//  InfoRow.swift
//  CineScope
//
//  Created by Agah Ozdemir on 11.08.2025.
//

import UIKit

final class InfoRow: UIView {
    private let iconView = UIImageView()
    private let titleLabel = UILabel()
    private let valueLabel = UILabel()

    init(iconSystemName: String, title: String) {
        super.init(frame: .zero)
        setup()
        setTitle(title, iconSystemName: iconSystemName)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func setup() {
        iconView.tintColor = PersonDetailPalette.bodyText
        iconView.preferredSymbolConfiguration = .init(pointSize: 18, weight: .semibold)
        iconView.setContentHuggingPriority(.required, for: .horizontal)

        titleLabel.font = .preferredFont(forTextStyle: .caption1).with(weight: .semibold)
        titleLabel.textColor = PersonDetailPalette.secondaryText

        valueLabel.font = .preferredFont(forTextStyle: .body)
        valueLabel.textColor = PersonDetailPalette.bodyText
        valueLabel.numberOfLines = 0

        let textStack = UIStackView(arrangedSubviews: [titleLabel, valueLabel])
        textStack.axis = .vertical
        textStack.spacing = 4

        let h = UIStackView(arrangedSubviews: [iconView, textStack])
        h.axis = .horizontal
        h.spacing = 12
        h.alignment = .top
        h.translatesAutoresizingMaskIntoConstraints = false

        addSubview(h)
        NSLayoutConstraint.activate([
            iconView.widthAnchor.constraint(equalToConstant: 22),
            iconView.heightAnchor.constraint(equalToConstant: 22),
            h.topAnchor.constraint(equalTo: topAnchor, constant: 6),
            h.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 2),
            h.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -2),
            h.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -6)
        ])
    }

    func setTitle(_ title: String, iconSystemName: String) {
        titleLabel.text = title
        iconView.image = UIImage(systemName: iconSystemName)
        isAccessibilityElement = true
        accessibilityTraits = .staticText
    }

    func setValue(_ text: String?) {
        valueLabel.text = text
        accessibilityLabel = [titleLabel.text, text].compactMap { $0 }.joined(separator: ": ")
    }
}
