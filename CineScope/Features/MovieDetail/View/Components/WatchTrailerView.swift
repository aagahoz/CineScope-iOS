//
//  WatchTrailerView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 12.08.2025.
//

import UIKit

final class WatchTrailerView: UIControl {

    private let blurBackground: UIVisualEffectView = {
        let v = UIVisualEffectView(effect: UIBlurEffect(style: .systemUltraThinMaterial))
        v.layer.cornerRadius = 14
        v.clipsToBounds = true
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let playIcon: UIImageView = {
        let iv = UIImageView(image: UIImage(systemName: "play.circle.fill"))
        iv.tintColor = MovieDetailPalette.trailerPlayIcon
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.setContentHuggingPriority(.required, for: .horizontal)
        return iv
    }()

    private let titleLabel: UILabel = {
        let l = UILabel()
        l.text = L.MovieDetail.watchTrailerTitle
        l.font = .preferredFont(forTextStyle: .headline)
        l.textColor = MovieDetailPalette.trailerTitle
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let subtitleLabel: UILabel = {
        let l = UILabel()
        l.text = L.MovieDetail.watchTrailerSubtitle
        l.font = .preferredFont(forTextStyle: .subheadline)
        l.textColor = MovieDetailPalette.trailerSubtitle
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let chevron: UIImageView = {
        let iv = UIImageView(image: UIImage(systemName: "chevron.right"))
        iv.tintColor = .tertiaryLabel
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.setContentHuggingPriority(.required, for: .horizontal)
        return iv
    }()

    private var youtubeKey: String?

    override init(frame: CGRect) {
        super.init(frame: frame)
        isHidden = true
        setupUI()
        addTarget(self, action: #selector(didTap), for: .touchUpInside)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func setupUI() {
        addSubview(blurBackground)
        blurBackground.isUserInteractionEnabled = false

        let textStack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        textStack.axis = .vertical
        textStack.spacing = 2
        textStack.translatesAutoresizingMaskIntoConstraints = false

        let root = UIStackView(arrangedSubviews: [playIcon, textStack, chevron])
        root.axis = .horizontal
        root.alignment = .center
        root.spacing = 12
        root.translatesAutoresizingMaskIntoConstraints = false

        blurBackground.contentView.addSubview(root)

        NSLayoutConstraint.activate([
            blurBackground.topAnchor.constraint(equalTo: topAnchor),
            blurBackground.leadingAnchor.constraint(equalTo: leadingAnchor),
            blurBackground.trailingAnchor.constraint(equalTo: trailingAnchor),
            blurBackground.bottomAnchor.constraint(equalTo: bottomAnchor),

            root.topAnchor.constraint(equalTo: blurBackground.topAnchor, constant: 14),
            root.bottomAnchor.constraint(equalTo: blurBackground.bottomAnchor, constant: -14),
            root.leadingAnchor.constraint(equalTo: blurBackground.leadingAnchor, constant: 14),
            root.trailingAnchor.constraint(equalTo: blurBackground.trailingAnchor, constant: -14),

            playIcon.widthAnchor.constraint(equalToConstant: 28),
            playIcon.heightAnchor.constraint(equalToConstant: 28),
        ])

        accessibilityLabel = L.MovieDetail.watchTrailerAXLabel
        accessibilityHint = L.MovieDetail.watchTrailerAXHint
    }

    func configure(youtubeKey: String?) {
        self.youtubeKey = youtubeKey
        isHidden = (youtubeKey == nil)
        isUserInteractionEnabled = (youtubeKey != nil)
        accessibilityElementsHidden = (youtubeKey == nil)
    }

    @objc private func didTap() {
        guard let key = youtubeKey,
              let top = UIApplication.shared.connectedScenes
                .compactMap({ ($0 as? UIWindowScene)?.keyWindow?.rootViewController })
                .first?.topMostViewController() else { return }

        UIImpactFeedbackGenerator(style: .soft).impactOccurred()
        animateTap()

        let vc = TrailerPlayerViewController(youtubeKey: key)
        vc.modalPresentationStyle = .formSheet
        top.present(vc, animated: true)
    }

    private func animateTap() {
        UIView.animate(withDuration: 0.12, animations: {
            self.transform = CGAffineTransform(scaleX: 0.98, y: 0.98)
        }) { _ in
            UIView.animate(withDuration: 0.12) { self.transform = .identity }
        }
    }
}

