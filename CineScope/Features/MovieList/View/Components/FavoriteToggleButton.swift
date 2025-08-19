//
//  FavoriteToggleButton.swift
//  CineScope
//
//  Created by Agah Ozdemir on 6.08.2025.
//

import UIKit

final class AnimatedFavoriteButton: UIControl {

    private let iconImageView: UIImageView = {
        let config = UIImage.SymbolConfiguration(pointSize: 24, weight: .bold)
        let imageView = UIImageView(image: UIImage(systemName: "heart", withConfiguration: config))
        imageView.tintColor = .white
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()

    private var isFavorite = false

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Public

    func setFavorite(_ favorite: Bool, animated: Bool = true) {
        isFavorite = favorite
        updateUI(animated: animated)
    }

    func toggle() {
        setFavorite(!isFavorite, animated: true)
        sendActions(for: .valueChanged)
    }

    // MARK: - Setup

    private func setup() {
        backgroundColor = MovieListPalette.favoriteButtonBackground
        layer.cornerRadius = 24
        clipsToBounds = false

        addSubview(iconImageView)
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            iconImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 28),
            iconImageView.heightAnchor.constraint(equalToConstant: 28),
            widthAnchor.constraint(equalToConstant: 48),
            heightAnchor.constraint(equalToConstant: 48)
        ])

        addTarget(self, action: #selector(handleTap), for: .touchUpInside)
    }

    @objc private func handleTap() {
        toggle()
        Haptic.feedback(style: .medium)
    }

    private func updateUI(animated: Bool) {
        let symbolConfig = UIImage.SymbolConfiguration(pointSize: 24, weight: .bold)
        let newImage = UIImage(systemName: isFavorite ? "heart.fill" : "heart", withConfiguration: symbolConfig)
        let tint = isFavorite ? MovieListPalette.favoriteIconFilled : MovieListPalette.favoriteIconOutline

        if animated {
            animateIcon()
        }

        iconImageView.image = newImage
        iconImageView.tintColor = tint

        addGlow(isFavorite)
    }

    private func animateIcon() {
        let pulse = CASpringAnimation(keyPath: "transform.scale")
        pulse.fromValue = isFavorite ? 0.8 : 1.2
        pulse.toValue = 1.0
        pulse.damping = 5
        pulse.initialVelocity = 3
        pulse.duration = pulse.settlingDuration

        let rotate = CABasicAnimation(keyPath: "transform.rotation")
        rotate.fromValue = isFavorite ? -Double.pi / 12 : Double.pi / 12
        rotate.toValue = 0
        rotate.duration = 0.2
        rotate.autoreverses = false
        rotate.repeatCount = 1

        iconImageView.layer.add(pulse, forKey: "pulse")
        iconImageView.layer.add(rotate, forKey: "rotate")

        if isFavorite {
            sparkle()
        } else {
            shrinkFade()
        }
    }
    
    private func shrinkFade() {
        UIView.animate(withDuration: 0.15, animations: {
            self.iconImageView.transform = CGAffineTransform(scaleX: 0.6, y: 0.6)
            self.iconImageView.alpha = 0.3
        }) { _ in
            UIView.animate(withDuration: 0.2) {
                self.iconImageView.transform = .identity
                self.iconImageView.alpha = 1.0
            }
        }
    }

    private func addGlow(_ enabled: Bool) {
        layer.shadowColor = MovieListPalette.favoriteGlow.cgColor
        layer.shadowRadius = enabled ? 12 : 0
        layer.shadowOpacity = enabled ? 0.6 : 0
        layer.shadowOffset = .zero
    }

    private func sparkle() {
        let sparkle = CAEmitterLayer()
        sparkle.emitterPosition = CGPoint(x: bounds.midX, y: bounds.midY)
        sparkle.emitterShape = .circle
        sparkle.emitterSize = CGSize(width: 10, height: 10)

        let cell = CAEmitterCell()
        cell.birthRate = 150
        cell.lifetime = 0.4
        cell.velocity = 100
        cell.scale = 0.02
        cell.emissionRange = .pi * 2
        let sparkleImage = UIImage(systemName: "sparkle")?.withTintColor(.white, renderingMode: .alwaysOriginal)
        cell.contents = sparkleImage?.cgImage
        
        sparkle.emitterCells = [cell]
        layer.addSublayer(sparkle)

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            sparkle.removeFromSuperlayer()
        }
    }
}
