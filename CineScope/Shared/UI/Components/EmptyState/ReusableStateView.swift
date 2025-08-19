//
//  ReusableStateView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 7.08.2025.
//

import UIKit

final class ReusableStateView: UIView {

    private let iconView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let messageLabel: UILabel = {
        let label = UILabel()
        label.textColor = .secondaryLabel
        label.font = .systemFont(ofSize: 17, weight: .medium)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let activityIndicator: UIActivityIndicatorView = {
        let spinner = UIActivityIndicatorView(style: .large)
        spinner.translatesAutoresizingMaskIntoConstraints = false
        return spinner
    }()

    private var type: StateViewType?

    init(type: StateViewType) {
        self.type = type
        super.init(frame: .zero)
        setupView()
        configure(for: type)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func update(type: StateViewType) {
        self.type = type
        configure(for: type)
    }

    private func setupView() {
        addSubview(iconView)
        addSubview(messageLabel)
        addSubview(activityIndicator)

        NSLayoutConstraint.activate([
            iconView.centerXAnchor.constraint(equalTo: centerXAnchor),
            iconView.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -40),
            iconView.widthAnchor.constraint(equalToConstant: 60),
            iconView.heightAnchor.constraint(equalToConstant: 60),

            activityIndicator.centerXAnchor.constraint(equalTo: iconView.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: iconView.centerYAnchor),

            messageLabel.topAnchor.constraint(equalTo: iconView.bottomAnchor, constant: 12),
            messageLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 32),
            messageLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -32)
        ])
    }

    private func configure(for type: StateViewType) {
        iconView.isHidden = false
        messageLabel.isHidden = false
        activityIndicator.stopAnimating()

        switch type {
        case .loading:
            iconView.isHidden = true
            messageLabel.isHidden = true
            activityIndicator.startAnimating()
        case .empty(let message, _), .error(let message, _):
            iconView.image = type.icon
            iconView.tintColor = type.tintColor
            messageLabel.text = message
        }
    }
}
