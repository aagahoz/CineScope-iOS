//
//  PersonBioView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 11.08.2025.
//

import UIKit
import Lottie

final class PersonBioView: UIView {

    var onToggleExpansion: ((Bool) -> Void)?

    private let cardView: UIVisualEffectView = {
        let blur = UIBlurEffect(style: .systemMaterial)
        let v = UIVisualEffectView(effect: blur)
        v.layer.cornerRadius = 16
        v.clipsToBounds = true
        v.layer.shadowColor = UIColor.black.cgColor
        v.layer.shadowOpacity = 0.06
        v.layer.shadowOffset = CGSize(width: 0, height: 2)
        v.layer.shadowRadius = 5
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let gradientOverlay: UIView = {
        let v = UIView()
        v.translatesAutoresizingMaskIntoConstraints = false
        let g = CAGradientLayer()
        g.colors = [UIColor.clear.cgColor, PersonDetailPalette.bioGradientEnd.cgColor]
        g.locations = [0.0, 1.0]
        v.layer.addSublayer(g)
        v.isUserInteractionEnabled = false
        return v
    }()

    private let verticalAccent: UIView = {
        let v = UIView()
        v.backgroundColor = PersonDetailPalette.accentMuted
        v.layer.cornerRadius = 2
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let titleLabel: UILabel = {
        let l = UILabel()
        l.text = L.PersonDetail.bioTitle
        l.font = .preferredFont(forTextStyle: .headline)
        l.textColor = PersonDetailPalette.bodyText
        return l
    }()

    private let bioLabel: UILabel = {
        let l = UILabel()
        l.numberOfLines = 3
        l.textColor = PersonDetailPalette.bodyText
        l.setContentHuggingPriority(.required, for: .vertical)
        l.setContentCompressionResistancePriority(.required, for: .vertical)
        return l
    }()

    private let chevronLottieView: LottieAnimationView = {
        let v = LottieAnimationView(name: "chevron-animated")
        v.translatesAutoresizingMaskIntoConstraints = false
        v.contentMode = .scaleAspectFit
        v.loopMode = .loop
        v.animationSpeed = 1.4
        v.tintColor = .systemGray2
        return v
    }()

    private var isExpanded = false

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView(); setupGesture()
    }
    required init?(coder: NSCoder) { super.init(coder: coder); setupView(); setupGesture() }

    private func setupView() {
        backgroundColor = .clear
        addSubview(cardView)
        cardView.contentView.addSubview(gradientOverlay)

        let textStack = UIStackView(arrangedSubviews: [titleLabel, bioLabel])
        textStack.axis = .vertical
        textStack.spacing = 8

        let hStack = UIStackView(arrangedSubviews: [verticalAccent, textStack, chevronLottieView])
        hStack.axis = .horizontal
        hStack.spacing = 12
        hStack.alignment = .top
        hStack.translatesAutoresizingMaskIntoConstraints = false
        hStack.isLayoutMarginsRelativeArrangement = true
        hStack.layoutMargins = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)

        cardView.contentView.addSubview(hStack)

        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: topAnchor),
            cardView.leadingAnchor.constraint(equalTo: leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: bottomAnchor),

            gradientOverlay.topAnchor.constraint(equalTo: cardView.topAnchor),
            gradientOverlay.leadingAnchor.constraint(equalTo: cardView.leadingAnchor),
            gradientOverlay.trailingAnchor.constraint(equalTo: cardView.trailingAnchor),
            gradientOverlay.bottomAnchor.constraint(equalTo: cardView.bottomAnchor),

            verticalAccent.widthAnchor.constraint(equalToConstant: 4),
            verticalAccent.heightAnchor.constraint(greaterThanOrEqualToConstant: 40),

            chevronLottieView.widthAnchor.constraint(equalToConstant: 25),
            chevronLottieView.heightAnchor.constraint(equalToConstant: 25),

            hStack.topAnchor.constraint(equalTo: cardView.contentView.topAnchor),
            hStack.bottomAnchor.constraint(equalTo: cardView.contentView.bottomAnchor),
            hStack.leadingAnchor.constraint(equalTo: cardView.contentView.leadingAnchor),
            hStack.trailingAnchor.constraint(equalTo: cardView.contentView.trailingAnchor)
        ])

        chevronLottieView.play(fromFrame: 0, toFrame: 30)
    }

    private func setupGesture() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(toggleExpansion))
        cardView.isUserInteractionEnabled = true
        cardView.addGestureRecognizer(tap)
    }

    func configure(text: String?) {
        let clean = text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        guard !clean.isEmpty else { isHidden = true; return }

        let paragraph = NSMutableParagraphStyle()
        paragraph.lineSpacing = 6
        paragraph.alignment = .justified

        bioLabel.attributedText = NSAttributedString(
            string: clean,
            attributes: [
                .font: UIFontMetrics.default.scaledFont(for: UIFont.systemFont(ofSize: 15)),
                .foregroundColor: UIColor.label,
                .paragraphStyle: paragraph
            ]
        )

        chevronLottieView.isHidden = clean.count < 220
        isHidden = false
    }

    @objc private func toggleExpansion() {
        guard !chevronLottieView.isHidden else { return }
        isExpanded.toggle()

        let targetLines = isExpanded ? 0 : 3
        let alpha: CGFloat = isExpanded ? 1.0 : 0.9
        let transform = isExpanded ? .identity : CGAffineTransform(scaleX: 0.985, y: 0.985)

        UIImpactFeedbackGenerator(style: .soft).impactOccurred()

        if !isExpanded {
            chevronLottieView.transform = .identity
            chevronLottieView.play(fromFrame: 0, toFrame: 30)
        } else {
            chevronLottieView.transform = CGAffineTransform(rotationAngle: .pi)
        }

        UIView.animate(withDuration: 0.35,
                       delay: 0,
                       usingSpringWithDamping: 0.85,
                       initialSpringVelocity: 0.5,
                       options: [.curveEaseInOut]) {
            self.bioLabel.numberOfLines = targetLines
            self.bioLabel.alpha = alpha
            self.bioLabel.transform = transform
            self.layoutIfNeeded()
        }

        onToggleExpansion?(isExpanded)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        if let g = gradientOverlay.layer.sublayers?.first as? CAGradientLayer {
            g.frame = gradientOverlay.bounds
        }
    }
}
