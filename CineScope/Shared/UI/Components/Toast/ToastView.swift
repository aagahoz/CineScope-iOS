//
//  ToastView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import UIKit

final class ToastView: UIView {

    private let iconImageView = UIImageView()
    private let messageLabel = UILabel()
    private let stackView = UIStackView()

    init(message: String, type: ToastType) {
        super.init(frame: .zero)
        setupUI(message: message, type: type)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI(message: String, type: ToastType) {
        backgroundColor = type.backgroundColor
        layer.cornerRadius = 16
        layer.masksToBounds = true

        iconImageView.image = type.icon
        iconImageView.tintColor = .white
        iconImageView.contentMode = .scaleAspectFit

        messageLabel.text = message
        messageLabel.textColor = .white
        messageLabel.font = .systemFont(ofSize: 14, weight: .medium)
        messageLabel.numberOfLines = 2

        stackView.axis = .horizontal
        stackView.spacing = 8
        stackView.alignment = .center

        stackView.addArrangedSubview(iconImageView)
        stackView.addArrangedSubview(messageLabel)

        addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: topAnchor, constant: 12),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -12),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),

            iconImageView.widthAnchor.constraint(equalToConstant: 20),
            iconImageView.heightAnchor.constraint(equalToConstant: 20)
        ])
    }
}
