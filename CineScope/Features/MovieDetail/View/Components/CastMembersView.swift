//
//  CastMembersView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import UIKit
import Kingfisher

final class CastMembersView: UIView {

    // MARK: - API
    var onCastTap: ((Int) -> Void)?

    // MARK: - State
    private var members: [CastMember] = []

    // MARK: - UI
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = L.MovieDetail.castTitle
        label.font = .preferredFont(forTextStyle: .title2)
        label.textColor = MovieDetailPalette.sectionTitle
        return label
    }()

    private let scrollView: UIScrollView = {
        let scroll = UIScrollView()
        scroll.showsHorizontalScrollIndicator = false
        scroll.translatesAutoresizingMaskIntoConstraints = false
        scroll.delaysContentTouches = false   // tap daha çabuk düşsün
        scroll.canCancelContentTouches = true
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

    deinit { print("☠️ deinit CastMembersView") }

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupLayout()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Layout
    private func setupLayout() {
        let verticalStack = UIStackView(arrangedSubviews: [titleLabel, scrollView])
        verticalStack.axis = .vertical
        verticalStack.spacing = 8
        verticalStack.translatesAutoresizingMaskIntoConstraints = false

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

    // MARK: - Render
    func configure(with members: [CastMember]) {
        self.members = members
        placeholderLabel.isHidden = true
        loadingIndicator.stopAnimating()
        stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }

        for (index, member) in members.enumerated() {
            let card = createCard(for: member)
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
        placeholderLabel.text = L.MovieDetail.castEmpty
        placeholderLabel.isHidden = false
    }

    func showError(_ message: String) {
        stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        loadingIndicator.stopAnimating()
        placeholderLabel.text = message.isEmpty ? L.MovieDetail.castErrorGeneric : message
        placeholderLabel.isHidden = false
    }

    // MARK: - Card
    private func createCard(for member: CastMember) -> UIView {
        let container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false
        container.widthAnchor.constraint(equalToConstant: 100).isActive = true

        // person id taşı
        container.tag = member.base.id ?? -1
        container.isUserInteractionEnabled = true

        // tap gesture – RecommendedMoviesView ile aynı
        let tap = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
        container.addGestureRecognizer(tap)

        let imageView = UIImageView()
        imageView.layer.cornerRadius = 8
        imageView.clipsToBounds = true
        imageView.contentMode = .scaleAspectFill
        imageView.backgroundColor = .secondarySystemBackground

        if let path = member.base.profilePath,
           let url = TMDBNetworkManager.makeImageURL(path: path, size: .w185) {
            imageView.kf.setImage(
                with: url,
                options: [.backgroundDecode, .transition(.fade(0.2)), .cacheOriginalImage]
            )
        } else {
            imageView.image = UIImage(systemName: "person.crop.rectangle")
            imageView.tintColor = .secondaryLabel
        }

        let nameLabel = UILabel()
        nameLabel.text = member.base.name
        nameLabel.font = .systemFont(ofSize: 13, weight: .semibold)
        nameLabel.textColor = .label
        nameLabel.textAlignment = .center
        nameLabel.numberOfLines = 2

        let characterLabel = UILabel()
        characterLabel.text = member.character
        characterLabel.font = .systemFont(ofSize: 11)
        characterLabel.textColor = .secondaryLabel
        characterLabel.textAlignment = .center
        characterLabel.numberOfLines = 1

        let stack = UIStackView(arrangedSubviews: [imageView, nameLabel, characterLabel])
        stack.axis = .vertical
        stack.spacing = 4
        stack.alignment = .center

        imageView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            imageView.heightAnchor.constraint(equalToConstant: 120),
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
        guard id > 0 else { return }
        onCastTap?(id)
    }
}

// MARK: - Cleanup
extension CastMembersView {
    func unloadImagesAndClear() {
        stackView.arrangedSubviews.forEach { v in
            v.subviews.forEach { candidate in
                (candidate as? UIImageView)?.kf.cancelDownloadTask()
                (candidate as? UIImageView)?.image = nil
            }
        }
        stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        members.removeAll()
    }
}
