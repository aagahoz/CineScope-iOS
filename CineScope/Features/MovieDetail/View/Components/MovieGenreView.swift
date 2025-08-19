//
//  MovieGenreView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 7.08.2025.
//

import UIKit

final class MovieGenreView: UIView {

    // MARK: - Properties

    private let scrollView: UIScrollView = {
        let scroll = UIScrollView()
        scroll.showsHorizontalScrollIndicator = false
        scroll.translatesAutoresizingMaskIntoConstraints = false
        return scroll
    }()

    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 8
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }

    // MARK: - Setup

    private func setupView() {
        addSubview(scrollView)
        scrollView.addSubview(stackView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: trailingAnchor),

            stackView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            stackView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -16),
            stackView.heightAnchor.constraint(equalTo: scrollView.frameLayoutGuide.heightAnchor)
        ])
    }

    // MARK: - Configuration

    func configure(with genres: [Genre]?) {
        stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }

        guard let genres = genres, !genres.isEmpty else {
            self.isHidden = true
            return
        }

        self.isHidden = false

        for genre in genres {
            let badge = GenreBadgeView(genre: genre)
            stackView.addArrangedSubview(badge)
        }
    }
}

final class GenreBadgeView: UIView {

    private let iconImageView = UIImageView()
    private let nameLabel = UILabel()
    private let hStack = UIStackView()

    init(genre: Genre) {
        super.init(frame: .zero)
        setupView()
        configure(with: genre)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView() {
        backgroundColor = UIColor.secondarySystemBackground.withAlphaComponent(0.6)
        layer.cornerRadius = 16
        layer.masksToBounds = true

        hStack.axis = .horizontal
        hStack.spacing = 6
        hStack.alignment = .center
        hStack.translatesAutoresizingMaskIntoConstraints = false

        iconImageView.contentMode = .scaleAspectFit
        iconImageView.tintColor = .white
        iconImageView.translatesAutoresizingMaskIntoConstraints = false

        nameLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        nameLabel.textColor = .white
        nameLabel.translatesAutoresizingMaskIntoConstraints = false

        hStack.addArrangedSubview(iconImageView)
        hStack.addArrangedSubview(nameLabel)
        addSubview(hStack)

        NSLayoutConstraint.activate([
            iconImageView.widthAnchor.constraint(equalToConstant: 16),
            iconImageView.heightAnchor.constraint(equalToConstant: 16),

            hStack.topAnchor.constraint(equalTo: topAnchor, constant: 6),
            hStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -6),
            hStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12),
            hStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12)
        ])
    }

    private func configure(with genre: Genre) {
        let meta = GenreMeta.info(for: genre.id)
        iconImageView.image = UIImage(systemName: meta.icon)
        iconImageView.tintColor = meta.color
        nameLabel.text = genre.name
        backgroundColor = meta.color.withAlphaComponent(0.25)
    }
}
