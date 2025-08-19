//
//  RecommendedMoviesView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import UIKit
import Kingfisher

final class RecommendedMoviesView: UIView {

    var onMovieTap: ((Int) -> Void)?

    private var movies: [MovieRecommendation] = []

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = L.MovieDetail.recommendedMoviesTitle
        label.font = .preferredFont(forTextStyle: .title2)
        label.textColor = MovieDetailPalette.sectionTitle
        return label
    }()

    private let scrollView: UIScrollView = {
        let scroll = UIScrollView()
        scroll.showsHorizontalScrollIndicator = false
        scroll.translatesAutoresizingMaskIntoConstraints = false
        return scroll
    }()

    private let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    private let placeholderLabel: UILabel = {
        let label = UILabel()
        label.font = .italicSystemFont(ofSize: 14)
        label.textColor = MovieDetailPalette.placeholderText
        label.textAlignment = .center
        label.numberOfLines = 2
        label.isHidden = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let loadingIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .medium)
        indicator.hidesWhenStopped = true
        indicator.translatesAutoresizingMaskIntoConstraints = false
        return indicator
    }()
    
    deinit { print("☠️ deinit RecommendedMoviesView") }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupLayout()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupLayout() {
        let verticalStack = UIStackView(arrangedSubviews: [titleLabel, scrollView])
        verticalStack.axis = .vertical
        verticalStack.spacing = 8
        verticalStack.translatesAutoresizingMaskIntoConstraints = false
        placeholderLabel.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(verticalStack)
        scrollView.addSubview(contentView)
        contentView.addSubview(stackView)
        contentView.addSubview(placeholderLabel)
        contentView.addSubview(loadingIndicator)
        
        NSLayoutConstraint.activate([
            verticalStack.topAnchor.constraint(equalTo: topAnchor),
            verticalStack.leadingAnchor.constraint(equalTo: leadingAnchor),
            verticalStack.trailingAnchor.constraint(equalTo: trailingAnchor),
            verticalStack.bottomAnchor.constraint(equalTo: bottomAnchor),

            scrollView.heightAnchor.constraint(equalToConstant: 180),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.heightAnchor.constraint(equalTo: scrollView.heightAnchor),

            stackView.topAnchor.constraint(equalTo: contentView.topAnchor),
            stackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            stackView.heightAnchor.constraint(equalTo: contentView.heightAnchor),

            placeholderLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            placeholderLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            placeholderLabel.widthAnchor.constraint(lessThanOrEqualTo: contentView.widthAnchor, multiplier: 0.8),

            loadingIndicator.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            loadingIndicator.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }

    func configure(with movies: [MovieRecommendation]) {
        self.movies = movies
        placeholderLabel.isHidden = true
        loadingIndicator.stopAnimating()
        stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }

        for (index, movie) in movies.enumerated() {
            let card = createCard(for: movie)
            card.alpha = 0
            card.transform = CGAffineTransform(translationX: 30, y: 0)

            stackView.addArrangedSubview(card)

            UIView.animate(withDuration: 0.4,
                           delay: Double(index) * 0.2,
                           usingSpringWithDamping: 0.8,
                           initialSpringVelocity: 0.5,
                           options: []) {
                card.alpha = 1
                card.transform = .identity
            }
        }
    }

    func showLoading() {
        stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        placeholderLabel.isHidden = true
        loadingIndicator.startAnimating()
    }

    func showEmpty() {
        stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        loadingIndicator.stopAnimating()
        placeholderLabel.text = "No recommendations found."
        placeholderLabel.isHidden = false
    }

    func showError(_ message: String) {
        stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        loadingIndicator.stopAnimating()
        placeholderLabel.text = message
        placeholderLabel.isHidden = false
    }

    private func createCard(for movie: MovieRecommendation) -> UIView {
        let container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false
        container.widthAnchor.constraint(equalToConstant: 100).isActive = true
        container.tag = movie.id

        let tap = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
        container.addGestureRecognizer(tap)
        container.isUserInteractionEnabled = true

        let imageView = UIImageView()
        imageView.layer.cornerRadius = 8
        imageView.clipsToBounds = true
        imageView.contentMode = .scaleAspectFill
        imageView.backgroundColor = .secondarySystemBackground

        if let path = movie.posterPath,
           let url = TMDBNetworkManager.makeImageURL(path: path, size: .w200) {
            imageView.kf.setImage(
                with: url,
                options: [.backgroundDecode, .transition(.fade(0.2)), .cacheOriginalImage]
            )
        } else {
            imageView.image = UIImage(systemName: "film")
            imageView.tintColor = .secondaryLabel
        }

        let titleLabel = UILabel()
        titleLabel.text = movie.title
        titleLabel.font = .systemFont(ofSize: 13, weight: .semibold)
        titleLabel.textColor = .label
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 2

        let stack = UIStackView(arrangedSubviews: [imageView, titleLabel])
        stack.axis = .vertical
        stack.spacing = 6
        stack.alignment = .center

        imageView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            imageView.heightAnchor.constraint(equalToConstant: 140),
            imageView.widthAnchor.constraint(equalToConstant: 100)
        ])

        container.addSubview(stack)
        stack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: container.topAnchor),
            stack.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            stack.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: container.trailingAnchor)
        ])

        return container
    }

    @objc private func handleTap(_ sender: UITapGestureRecognizer) {
        guard let view = sender.view else { return }
        let id = view.tag
        guard id != -1 else { return }
        onMovieTap?(id)
    }
}

extension RecommendedMoviesView {
    func unloadImagesAndClear() {
        // İndirmeyi iptal et
        stackView.arrangedSubviews.forEach { v in
            v.subviews.forEach { candidate in
                (candidate as? UIImageView)?.kf.cancelDownloadTask()
                (candidate as? UIImageView)?.image = nil
            }
        }
        // Görünümü de boşalt (opsiyonel)
        stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        movies.removeAll()
    }
}
