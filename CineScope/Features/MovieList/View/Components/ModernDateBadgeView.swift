//
//  ModernDateBadgeView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import UIKit

final class ModernDateBadgeView: UIView {

    // MARK: - UI

    private let iconImageView: UIImageView = {
        let config = UIImage.SymbolConfiguration(pointSize: 13, weight: .bold)
        let image = UIImage(systemName: "bolt.fill", withConfiguration: config)
        let iv = UIImageView(image: image)
        iv.tintColor = UIColor.white.withAlphaComponent(0.85)
        iv.setContentHuggingPriority(.required, for: .horizontal)
        return iv
    }()

    private let label: UILabel = {
        let lbl = UILabel()
        lbl.font = UIFont.systemFont(ofSize: 12.5, weight: .medium)
        lbl.textColor = .white
        lbl.setContentHuggingPriority(.defaultLow, for: .horizontal)
        return lbl
    }()

    private let stack: UIStackView = {
        let s = UIStackView()
        s.axis = .horizontal
        s.spacing = 4
        s.alignment = .center
        s.distribution = .fill
        return s
    }()

    private let blurContainer: UIVisualEffectView = {
        let blur = UIBlurEffect(style: .systemUltraThinMaterialDark)
        let view = UIVisualEffectView(effect: blur)
        view.layer.cornerRadius = 7
        view.clipsToBounds = true
        return view
    }()

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup

    private func setupView() {
        backgroundColor = .clear

        stack.addArrangedSubview(iconImageView)
        stack.addArrangedSubview(label)

        addSubview(blurContainer)
        blurContainer.contentView.addSubview(stack)

        blurContainer.translatesAutoresizingMaskIntoConstraints = false
        stack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            blurContainer.topAnchor.constraint(equalTo: topAnchor),
            blurContainer.bottomAnchor.constraint(equalTo: bottomAnchor),
            blurContainer.leadingAnchor.constraint(equalTo: leadingAnchor),
            blurContainer.trailingAnchor.constraint(equalTo: trailingAnchor),

            stack.topAnchor.constraint(equalTo: blurContainer.topAnchor, constant: 4),
            stack.bottomAnchor.constraint(equalTo: blurContainer.bottomAnchor, constant: -4),
            stack.leadingAnchor.constraint(equalTo: blurContainer.leadingAnchor, constant: 8),
            stack.trailingAnchor.constraint(equalTo: blurContainer.trailingAnchor, constant: -8),
        ])
    }

    // MARK: - Configure

    func setDate(_ dateString: String) {
        label.text = dateString
    }
}
