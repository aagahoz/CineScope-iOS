import UIKit
import Lottie

final class MovieOverviewView: UIView {

    // MARK: - Public Callback
    var onToggleExpansion: ((Bool) -> Void)?
    
    // MARK: - UI Elements
    
    private let cardView: UIVisualEffectView = {
        let blur = UIBlurEffect(style: .systemMaterial)
        let view = UIVisualEffectView(effect: blur)
        view.layer.cornerRadius = 16
        view.clipsToBounds = true
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.06
        view.layer.shadowOffset = CGSize(width: 0, height: 2)
        view.layer.shadowRadius = 5
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let gradientOverlay: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        let gradient = CAGradientLayer()
        gradient.colors = [
            UIColor.clear.cgColor,
            MovieDetailPalette.overviewGradientBottom.withAlphaComponent(0.30).cgColor
        ]
        gradient.locations = [0.0, 1.0]
        view.layer.addSublayer(gradient)
        view.isUserInteractionEnabled = false
        return view
    }()

    private let verticalAccent = UIView()

    private let overviewLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 3
        label.textColor = MovieDetailPalette.overviewText
        label.translatesAutoresizingMaskIntoConstraints = false
        label.setContentHuggingPriority(.required, for: .vertical)
        label.setContentCompressionResistancePriority(.required, for: .vertical)
        return label
    }()

    private let chevronLottieView: LottieAnimationView = {
        let animationView = LottieAnimationView(name: "chevron-animated")
        animationView.translatesAutoresizingMaskIntoConstraints = false
        animationView.contentMode = .scaleAspectFit
        animationView.loopMode = .loop
        animationView.animationSpeed = 1.4
        animationView.tintColor = MovieDetailPalette.chevronTint
        return animationView
    }()
    
    // MARK: - State

    private var isExpanded = false

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
        setupGesture()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
        setupGesture()
    }

    // MARK: - Setup

    private func setupView() {
        backgroundColor = .clear
        addSubview(cardView)
        cardView.contentView.addSubview(gradientOverlay)
        
        verticalAccent.backgroundColor = MovieDetailPalette.overviewAccent
        verticalAccent.layer.cornerRadius = 2
        verticalAccent.translatesAutoresizingMaskIntoConstraints = false

        let paragraph = NSMutableParagraphStyle()
        paragraph.lineSpacing = 6
        paragraph.alignment = .justified
        overviewLabel.attributedText = NSAttributedString(string: "", attributes: [
            .paragraphStyle: paragraph
        ])
        
        let hStack = UIStackView(arrangedSubviews: [verticalAccent, overviewLabel, chevronLottieView])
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

    // MARK: - Configure

    func configure(with text: String?) {
        guard let text = text?.trimmingCharacters(in: .whitespacesAndNewlines), !text.isEmpty else {
            isHidden = true
            return
        }

        let paragraph = NSMutableParagraphStyle()
        paragraph.lineSpacing = 6
        paragraph.alignment = .justified

        overviewLabel.attributedText = NSAttributedString(string: text, attributes: [
            .font: UIFontMetrics.default.scaledFont(for: UIFont.systemFont(ofSize: 15)),
            .foregroundColor: UIColor.label,
            .paragraphStyle: paragraph
        ])

        isHidden = false
    }

    // MARK: - Expand / Collapse

    @objc private func toggleExpansion() {
        isExpanded.toggle()

        let targetLines = isExpanded ? 0 : 3
        let alpha: CGFloat = isExpanded ? 1.0 : 0.85
        let transform = isExpanded ? .identity : CGAffineTransform(scaleX: 0.98, y: 0.98)

        let haptic = UIImpactFeedbackGenerator(style: .soft)
        haptic.impactOccurred()

        // 🔁 Chevron Lottie animation play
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
            self.overviewLabel.numberOfLines = targetLines
            self.overviewLabel.alpha = alpha
            self.overviewLabel.transform = transform
            self.layoutIfNeeded()
        }

        onToggleExpansion?(isExpanded)
    }
}

extension MovieOverviewView {
    func stopAnimations() {
        // Eğer bir gradient layer varsa, tüm animasyonlarını durdur
        layer.sublayers?.forEach { sublayer in
            if let gradientLayer = sublayer as? CAGradientLayer {
                gradientLayer.removeAllAnimations()
            }
        }
        
        // Lottie animasyonu kullanılıyorsa durdur
        if let lottieView = subviews.first(where: { $0 is LottieAnimationView }) as? LottieAnimationView {
            lottieView.stop()
        }
        
        // UIView & CALayer animasyonlarını temizle
        layer.removeAllAnimations()
        subviews.forEach { $0.layer.removeAllAnimations() }
    }
}
