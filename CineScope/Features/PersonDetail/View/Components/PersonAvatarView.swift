//
//  PersonAvatarView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 11.08.2025.
//

import UIKit
import Kingfisher

final class PersonAvatarView: UIView {
    private let ring = CAGradientLayer()
    private let imageWrapper = UIView()
    private let imageView = UIImageView()
    private let shimmer = CAGradientLayer()

    override init(frame: CGRect) {
        super.init(frame: frame); setup()
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func setup() {
        ring.colors = [
            PersonDetailPalette.avatarRingStart.withAlphaComponent(0.9).cgColor,
            PersonDetailPalette.avatarRingMid.withAlphaComponent(0.9).cgColor,
            PersonDetailPalette.avatarRingEnd.withAlphaComponent(0.9).cgColor,
        ]
        ring.startPoint = CGPoint(x: 0, y: 0)
        ring.endPoint   = CGPoint(x: 1, y: 1)
        layer.addSublayer(ring)

        imageWrapper.backgroundColor = PersonDetailPalette.galleryPlaceholderBG
        imageWrapper.layer.cornerCurve = .continuous
        imageWrapper.layer.cornerRadius = 16
        imageWrapper.layer.masksToBounds = true
        addSubview(imageWrapper)
        imageWrapper.translatesAutoresizingMaskIntoConstraints = false

        imageView.clipsToBounds = true
        imageView.contentMode = .scaleAspectFill
        imageView.tintColor = .tertiaryLabel
        imageView.image = UIImage(systemName: "person.fill")
        imageWrapper.addSubview(imageView)
        imageView.translatesAutoresizingMaskIntoConstraints = false

        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.08
        layer.shadowRadius = 12
        layer.shadowOffset = CGSize(width: 0, height: 8)

        shimmer.colors = [
            PersonDetailPalette.shimmerDark.cgColor,
            PersonDetailPalette.shimmerLight.cgColor,
            PersonDetailPalette.shimmerDark.cgColor,
        ]
        shimmer.startPoint = CGPoint(x: 0, y: 0.5)
        shimmer.endPoint = CGPoint(x: 1, y: 0.5)
        shimmer.locations = [0, 0.5, 1]
        shimmer.isHidden = true
        imageWrapper.layer.addSublayer(shimmer)

        NSLayoutConstraint.activate([
            imageWrapper.topAnchor.constraint(equalTo: topAnchor, constant: 3),
            imageWrapper.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 3),
            imageWrapper.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -3),
            imageWrapper.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -3),

            imageView.topAnchor.constraint(equalTo: imageWrapper.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: imageWrapper.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: imageWrapper.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: imageWrapper.bottomAnchor)
        ])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        ring.frame = bounds
        let path = UIBezierPath(roundedRect: bounds, cornerRadius: 16)
        let mask = CAShapeLayer()
        mask.path = path.cgPath
        ring.mask = mask
        shimmer.frame = imageWrapper.bounds
    }

    func setImage(url: URL?) {
        startShimmer(true)
        #if canImport(Kingfisher)
        if let url {
            imageView.kf.setImage(
                with: url,
                placeholder: UIImage(systemName: "person.fill"),
                options: [.transition(.fade(0.25)), .cacheOriginalImage]
            ) { [weak self] _ in
                self?.startShimmer(false)
            }
        } else {
            imageView.image = UIImage(systemName: "person.fill")
            startShimmer(false)
        }
        #else
        guard let url else {
            imageView.image = UIImage(systemName: "person.fill")
            startShimmer(false); return
        }
        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            DispatchQueue.main.async {
                defer { self?.startShimmer(false) }
                self?.imageView.image = data.flatMap(UIImage.init(data:)) ?? UIImage(systemName: "person.fill")
            }
        }.resume()
        #endif
    }

    private func startShimmer(_ on: Bool) {
        shimmer.isHidden = !on
        if on {
            let anim = CABasicAnimation(keyPath: "locations")
            anim.fromValue = [-1, -0.5, 0]
            anim.toValue   = [ 1,  1.5, 2]
            anim.duration = 1.2
            anim.repeatCount = .infinity
            shimmer.add(anim, forKey: "shimmer")
        } else {
            shimmer.removeAnimation(forKey: "shimmer")
        }
    }
}
