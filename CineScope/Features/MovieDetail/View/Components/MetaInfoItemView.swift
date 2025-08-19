//
//  MetaInfoItemView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 6.08.2025.
//

import UIKit

final class MetaInfoItemView: UIView {

    private let imageView = UIImageView()
    private let emojiLabel = UILabel()
    private let valueLabel = UILabel()
    private let titleLabel = UILabel()

    init(iconName: String? = nil, emoji: String? = nil, title: String, value: String) {
        super.init(frame: .zero)
        setupView()

        if let iconName = iconName {
            let config = UIImage.SymbolConfiguration(pointSize: 20, weight: .medium)
            imageView.image = UIImage(systemName: iconName, withConfiguration: config)
            imageView.tintColor = .label
            imageView.isHidden = false
            emojiLabel.isHidden = true
        } else if let emoji = emoji {
            emojiLabel.text = emoji
            emojiLabel.font = .systemFont(ofSize: 20)
            imageView.isHidden = true
            emojiLabel.isHidden = false
        }

        titleLabel.text = title
        valueLabel.text = value
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView() {
        backgroundColor = MovieDetailPalette.infoCardBackground
        layer.cornerRadius = 12
        layer.shadowColor = UIColor.black.withAlphaComponent(0.05).cgColor
        layer.shadowOffset = CGSize(width: 0, height: 1)
        layer.shadowOpacity = 0.6
        layer.shadowRadius = 4

        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.tintColor = MovieDetailPalette.infoIcon
        imageView.setContentHuggingPriority(.defaultHigh, for: .vertical)
        imageView.setContentCompressionResistancePriority(.defaultHigh, for: .vertical)

        emojiLabel.textAlignment = .center
        emojiLabel.translatesAutoresizingMaskIntoConstraints = false

        titleLabel.font = UIFont.preferredFont(forTextStyle: .footnote)
        titleLabel.textColor = MovieDetailPalette.infoTitle
        titleLabel.textAlignment = .center

        valueLabel.font = UIFont.preferredFont(forTextStyle: .subheadline)
        valueLabel.textColor = MovieDetailPalette.infoValue
        valueLabel.adjustsFontSizeToFitWidth = true
        valueLabel.minimumScaleFactor = 0.75
        valueLabel.textAlignment = .center
        valueLabel.setContentCompressionResistancePriority(.defaultHigh, for: .vertical)

        let iconStack = UIStackView(arrangedSubviews: [imageView, emojiLabel])
        iconStack.axis = .vertical
        iconStack.alignment = .center
        iconStack.spacing = 0

        let stack = UIStackView(arrangedSubviews: [iconStack, valueLabel, titleLabel])
        stack.axis = .vertical
        stack.spacing = 4
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false

        addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -8),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8)
        ])
    }
}
