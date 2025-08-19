//
//  PopularityLottieBadgeView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 6.08.2025.
//

import UIKit
import Lottie

final class PopularityLottieBadgeView: UIView {

    private let backgroundEffectView = UIVisualEffectView(effect: UIBlurEffect(style: .systemMaterialDark))
    private let animationView = LottieAnimationView()

    init(level: PopularityLottieLevel) {
        super.init(frame: .zero)
        setupUI()
        setupAnimation(level: level)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        backgroundColor = .clear
        translatesAutoresizingMaskIntoConstraints = false
        layer.cornerRadius = 20
        clipsToBounds = true

        backgroundEffectView.layer.cornerRadius = 20
        backgroundEffectView.clipsToBounds = true
        addSubview(backgroundEffectView)

        animationView.loopMode = .loop
        animationView.contentMode = .scaleAspectFit
        backgroundEffectView.contentView.addSubview(animationView)

        backgroundEffectView.translatesAutoresizingMaskIntoConstraints = false
        animationView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            backgroundEffectView.topAnchor.constraint(equalTo: topAnchor),
            backgroundEffectView.bottomAnchor.constraint(equalTo: bottomAnchor),
            backgroundEffectView.leadingAnchor.constraint(equalTo: leadingAnchor),
            backgroundEffectView.trailingAnchor.constraint(equalTo: trailingAnchor),

            animationView.topAnchor.constraint(equalTo: backgroundEffectView.topAnchor, constant: 4),
            animationView.bottomAnchor.constraint(equalTo: backgroundEffectView.bottomAnchor, constant: -4),
            animationView.leadingAnchor.constraint(equalTo: backgroundEffectView.leadingAnchor, constant: 4),
            animationView.trailingAnchor.constraint(equalTo: backgroundEffectView.trailingAnchor, constant: -4)
        ])
    }

    private func setupAnimation(level: PopularityLottieLevel) {
        animationView.animation = LottieAnimation.named(level.animationName)
        animationView.play()
    }
}
