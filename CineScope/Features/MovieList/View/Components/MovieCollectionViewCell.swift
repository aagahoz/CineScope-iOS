//
//  MovieCollectionViewCell.swift
//  CineScope
//
//  Created by Agah Ozdemir on 1.08.2025.
//

import UIKit
import Kingfisher

final class MovieCollectionViewCell: UICollectionViewCell {

    static let identifier = "MovieCollectionViewCell"
    var onFavoriteTapped: (() -> Void)?
    private var viewModel: MovieListCellViewModel?

    private let posterImageView = UIImageView.makePosterImageView()
    private let overlayView = UIView.makeOverlayView()
    private let favoriteButton = AnimatedFavoriteButton()
    private var popularityBadgeView: PopularityLottieBadgeView?
    private let titleLabel = UILabel.makeTitleLabel()
    private let voteView = MovieVoteView()
    private let dateBadgeView = ModernDateBadgeView()

    private let infoStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 4
        return stack
    }()

    private let infoRowContainer = UIView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
        applyGradient()
        applyBottomGradient()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        posterImageView.kf.cancelDownloadTask()
        posterImageView.image = nil
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with viewModel: MovieListCellViewModel) {
        self.viewModel = viewModel
        titleLabel.text = viewModel.title
        voteView.configure(average: viewModel.voteAverage, count: viewModel.voteCount)

        if let url = viewModel.posterURL {
            posterImageView.setPosterImage(url: viewModel.posterURL, placeholder: UIImage(named: "placeholder"))
        } else {
            posterImageView.image = UIImage(named: "placeholder")
        }

        if let releaseDate = viewModel.releaseDate {
            dateBadgeView.setDate(releaseDate)
        }

        updateFavoriteUI(isFavorite: viewModel.isFavorite)
        configurePopularityBadge(popularity: viewModel.popularity ?? 0)
    }

    private func configurePopularityBadge(popularity: Double) {
        popularityBadgeView?.removeFromSuperview()
        let level = PopularityLottieLevel(value: popularity)
        let badge = PopularityLottieBadgeView(level: level)
        popularityBadgeView = badge

        overlayView.addSubview(badge)
        badge.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            badge.topAnchor.constraint(equalTo: overlayView.topAnchor, constant: 12),
            badge.trailingAnchor.constraint(equalTo: overlayView.trailingAnchor, constant: -12),
            badge.widthAnchor.constraint(equalToConstant: 36),
            badge.heightAnchor.constraint(equalToConstant: 36)
        ])
    }

    private func setupViews() {
        contentView.setShadow()
        contentView.backgroundColor = .clear
        posterImageView.isUserInteractionEnabled = true
        favoriteButton.addTarget(self, action: #selector(favoriteTapped), for: .valueChanged)

        contentView.addSubview(posterImageView)
        posterImageView.addSubview(overlayView)
        overlayView.addSubview(infoStack)
        overlayView.addSubview(favoriteButton)

        infoStack.addArrangedSubview(titleLabel)
        infoStack.addArrangedSubview(infoRowContainer)

        infoRowContainer.addSubview(voteView)
        infoRowContainer.addSubview(dateBadgeView)

        setupConstraints()
    }

    private func setupConstraints() {
        [posterImageView, overlayView, favoriteButton, infoStack,
         infoRowContainer, voteView, dateBadgeView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }

        NSLayoutConstraint.activate([
            // Poster & overlay
            posterImageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            posterImageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            posterImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            posterImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),

            overlayView.topAnchor.constraint(equalTo: posterImageView.topAnchor),
            overlayView.bottomAnchor.constraint(equalTo: posterImageView.bottomAnchor),
            overlayView.leadingAnchor.constraint(equalTo: posterImageView.leadingAnchor),
            overlayView.trailingAnchor.constraint(equalTo: posterImageView.trailingAnchor),

            // Favorite button
            favoriteButton.bottomAnchor.constraint(equalTo: overlayView.bottomAnchor, constant: -16),
            favoriteButton.trailingAnchor.constraint(equalTo: overlayView.trailingAnchor, constant: -16),

            // Info stack
            infoStack.leadingAnchor.constraint(equalTo: overlayView.leadingAnchor, constant: 16),
            infoStack.trailingAnchor.constraint(lessThanOrEqualTo: overlayView.trailingAnchor, constant: -16),
            infoStack.bottomAnchor.constraint(equalTo: overlayView.bottomAnchor, constant: -20),

            // InfoRow (vote + date)
            infoRowContainer.heightAnchor.constraint(equalToConstant: 24),

            voteView.leadingAnchor.constraint(equalTo: infoRowContainer.leadingAnchor),
            voteView.topAnchor.constraint(equalTo: infoRowContainer.topAnchor),
            voteView.bottomAnchor.constraint(equalTo: infoRowContainer.bottomAnchor),

            dateBadgeView.leadingAnchor.constraint(equalTo: voteView.trailingAnchor, constant: 8),
            dateBadgeView.centerYAnchor.constraint(equalTo: voteView.centerYAnchor),
            dateBadgeView.trailingAnchor.constraint(lessThanOrEqualTo: infoRowContainer.trailingAnchor),

            dateBadgeView.heightAnchor.constraint(equalToConstant: 22),
            dateBadgeView.widthAnchor.constraint(lessThanOrEqualToConstant: 100)
        ])
    }

    private func applyGradient() {
        let gradient = CAGradientLayer()
        gradient.colors = [
            MovieListPalette.overlayGradientTop.cgColor,
            MovieListPalette.overlayGradientMid.cgColor,
            MovieListPalette.overlayGradientBottom.cgColor
        ]
        gradient.locations = [0.0, 0.6, 1.0]
        gradient.name = "customGradient"
        overlayView.layer.insertSublayer(gradient, at: 0)
    }

    private func applyBottomGradient() {
        let bottomGradient = CAGradientLayer()
        bottomGradient.name = "bottomGradient"
        bottomGradient.colors = [
            MovieListPalette.bottomGradientTop.cgColor,
            MovieListPalette.bottomGradientMid.cgColor,
            MovieListPalette.bottomGradientBottom.cgColor
        ]
        bottomGradient.locations = [0.0, 0.5, 1.0]
        overlayView.layer.insertSublayer(bottomGradient, at: 0)
    }

    override func layoutSubviews() {
        super.layoutSubviews()

        if let topGradient = overlayView.layer.sublayers?.first(where: { $0.name == "customGradient" }) as? CAGradientLayer {
            topGradient.frame = overlayView.bounds
            topGradient.cornerRadius = overlayView.layer.cornerRadius
        }

        if let bottomGradient = overlayView.layer.sublayers?.first(where: { $0.name == "bottomGradient" }) as? CAGradientLayer {
            let height = overlayView.bounds.height
            bottomGradient.frame = CGRect(
                x: 0,
                y: height * 0.6,
                width: overlayView.bounds.width,
                height: height * 0.4
            )
        }
    }

    @objc private func favoriteTapped() {
        onFavoriteTapped?()
    }

    private func updateFavoriteUI(isFavorite: Bool) {
        favoriteButton.setFavorite(isFavorite)
    }

    override func apply(_ layoutAttributes: UICollectionViewLayoutAttributes) {
        super.apply(layoutAttributes)
        guard let superview = superview else { return }
        let offset = (frame.minY - superview.bounds.minY) / superview.bounds.height
        posterImageView.transform = CGAffineTransform(translationX: 0, y: offset * 10)
    }
}

// MARK: - UI Helpers

private extension UIImageView {
    static func makePosterImageView() -> UIImageView {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.layer.cornerRadius = 16
        iv.layer.masksToBounds = true
        return iv
    }
}

private extension UIView {
    static func makeOverlayView() -> UIView {
        let view = UIView()
        view.backgroundColor = .clear
        view.layer.cornerRadius = 16
        view.clipsToBounds = false
        return view
    }

    func setShadow() {
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.0
        layer.shadowOffset = CGSize(width: 0, height: 5)
        layer.shadowRadius = 10
    }
}

private extension UILabel {
    static func makeTitleLabel() -> UILabel {
        let label = UILabel()
        label.font = UIFont.boldSystemFont(ofSize: 20)
        label.textColor = MovieListPalette.title
        label.numberOfLines = 2
        label.layer.shadowColor = UIColor.black.cgColor
        label.layer.shadowOpacity = 0
        label.layer.shadowRadius = 3
        label.layer.shadowOffset = CGSize(width: 1, height: 1)
        return label
    }

    static func makeSubLabel(color: UIColor) -> UILabel {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14)
        label.textColor = color
        return label
    }
}

private extension UIButton {
    static func makeFavoriteButton() -> UIButton {
        let button = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 20, weight: .medium)
        button.setImage(UIImage(systemName: "heart", withConfiguration: config), for: .normal)
        button.tintColor = .white
        return button
    }
}
