import UIKit
import Kingfisher

final class MovieBackdropView: UIView {

    // MARK: - Views

    private let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.clipsToBounds = true
        iv.backgroundColor = MovieDetailPalette.imagePlaceholder
        return iv
    }()

    private let blurEffectView: UIVisualEffectView = {
        let blur = UIBlurEffect(style: .systemMaterialDark)
        let view = UIVisualEffectView(effect: blur)
        view.translatesAutoresizingMaskIntoConstraints = false
        view.alpha = 0.0
        return view
    }()

    private let gradientView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.isUserInteractionEnabled = false
        return view
    }()
    
    private let runtimeContainer: UIVisualEffectView = {
        let blur = UIBlurEffect(style: .systemUltraThinMaterialDark)
        let container = UIVisualEffectView(effect: blur)
        container.translatesAutoresizingMaskIntoConstraints = false
        container.layer.cornerRadius = 16
        container.layer.masksToBounds = true

        // Sticker benzeri hafif shadow
        container.layer.shadowColor = UIColor.black.cgColor
        container.layer.shadowOpacity = 0.12
        container.layer.shadowOffset = CGSize(width: 0, height: 1)
        container.layer.shadowRadius = 3
        container.layer.masksToBounds = false

        return container
    }()

    private let runtimeIcon: UIImageView = {
        let config = UIImage.SymbolConfiguration(pointSize: 15, weight: .semibold)
        let image = UIImage(systemName: "timer", withConfiguration: config)
        let iv = UIImageView(image: image)
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.tintColor = .white
        return iv
    }()

    private let runtimeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 13, weight: .semibold)
        label.textColor = .white
        label.textAlignment = .center
        label.setContentHuggingPriority(.defaultLow, for: .horizontal)
        return label
    }()

    private let ratingContainer: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        view.layer.cornerRadius = 12
        view.clipsToBounds = true
        return view
    }()

    private let ratingLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 16)
        label.textColor = .white
        label.textAlignment = .center
        return label
    }()

    private let voteLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .white.withAlphaComponent(0.8)
        label.textAlignment = .center
        return label
    }()

    private let gradient: CAGradientLayer = {
        let layer = CAGradientLayer()
        layer.colors = [
            UIColor.clear.cgColor,
            MovieDetailPalette.screenBackground.cgColor
        ]
        layer.locations = [0.5, 1.0]
        return layer
    }()
    
    deinit { print("☠️ deinit MovieBackdropView") }

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup

    private func setupUI() {
        clipsToBounds = false
        backgroundColor = .clear

        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.3
        layer.shadowRadius = 25
        layer.shadowOffset = CGSize(width: 0, height: 10)
        layer.masksToBounds = false

        addSubview(imageView)
        imageView.addSubview(blurEffectView)
        addSubview(gradientView)
        addSubview(ratingContainer)
        
        addSubview(runtimeContainer)
        runtimeContainer.contentView.addSubview(runtimeIcon)
        runtimeContainer.contentView.addSubview(runtimeLabel)

        NSLayoutConstraint.activate([
            runtimeContainer.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            runtimeContainer.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16),

            runtimeIcon.leadingAnchor.constraint(equalTo: runtimeContainer.contentView.leadingAnchor, constant: 12),
            runtimeIcon.centerYAnchor.constraint(equalTo: runtimeLabel.centerYAnchor),
            runtimeIcon.widthAnchor.constraint(equalToConstant: 16),
            runtimeIcon.heightAnchor.constraint(equalToConstant: 16),

            runtimeLabel.topAnchor.constraint(equalTo: runtimeContainer.contentView.topAnchor, constant: 6),
            runtimeLabel.bottomAnchor.constraint(equalTo: runtimeContainer.contentView.bottomAnchor, constant: -6),
            runtimeLabel.leadingAnchor.constraint(equalTo: runtimeIcon.trailingAnchor, constant: 6),
            runtimeLabel.trailingAnchor.constraint(equalTo: runtimeContainer.contentView.trailingAnchor, constant: -12)
        ])

        let stack = UIStackView(arrangedSubviews: [ratingLabel, voteLabel])
        stack.axis = .vertical
        stack.spacing = 2
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        ratingContainer.addSubview(stack)

        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: topAnchor),
            imageView.bottomAnchor.constraint(equalTo: bottomAnchor),
            imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: trailingAnchor),

            blurEffectView.topAnchor.constraint(equalTo: imageView.topAnchor),
            blurEffectView.bottomAnchor.constraint(equalTo: imageView.bottomAnchor),
            blurEffectView.leadingAnchor.constraint(equalTo: imageView.leadingAnchor),
            blurEffectView.trailingAnchor.constraint(equalTo: imageView.trailingAnchor),

            gradientView.leadingAnchor.constraint(equalTo: leadingAnchor),
            gradientView.trailingAnchor.constraint(equalTo: trailingAnchor),
            gradientView.bottomAnchor.constraint(equalTo: bottomAnchor),
            gradientView.heightAnchor.constraint(equalToConstant: 120),

            ratingContainer.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            ratingContainer.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16),

            stack.topAnchor.constraint(equalTo: ratingContainer.topAnchor, constant: 6),
            stack.bottomAnchor.constraint(equalTo: ratingContainer.bottomAnchor, constant: -6),
            stack.leadingAnchor.constraint(equalTo: ratingContainer.leadingAnchor, constant: 10),
            stack.trailingAnchor.constraint(equalTo: ratingContainer.trailingAnchor, constant: -10),
        ])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradient.frame = gradientView.bounds
        if gradient.superlayer == nil {
            gradientView.layer.insertSublayer(gradient, at: 0)
        }
        layer.shadowPath = UIBezierPath(roundedRect: bounds, cornerRadius: 12).cgPath
    }

    // MARK: - Configure

    func configure(with url: URL?, rating: Double?, voteCount: Int?, runtime: Int?) {
        
        if let url = url {
           // ⬇️ eski kf.setImage yerine
               imageView.setBackdropImage(url: url)
           } else {
               imageView.image = UIImage(systemName: "photo")
               imageView.tintColor = .secondaryLabel
           }
        
        

        // ⭐️ Rating badge
        if let rating = rating {
            ratingLabel.text = "⭐️ \(String(format: "%.1f", rating))"
        } else {
            ratingLabel.text = nil
        }

        if let vote = voteCount {
            voteLabel.text = String(format: L.MovieDetail.votes, vote)
        } else {
            voteLabel.text = nil
        }
        
        if let runtime = runtime {
            let hours = runtime / 60
            let mins = runtime % 60
            runtimeLabel.text = "\(String(format: L.MovieDetail.runtimeHours, hours)) \(String(format: L.MovieDetail.runtimeMinutes, mins))"
        } else {
            runtimeLabel.text = nil
            runtimeContainer.isHidden = true
        }

        ratingContainer.isHidden = (rating == nil && voteCount == nil)
    }

    // MARK: - Parallax Effect

    func applyParallax(offsetY: CGFloat) {
        let parallaxOffset = min(0, offsetY * 0.3)
        transform = CGAffineTransform(translationX: 0, y: parallaxOffset)
    }
    
    func unload() {
        // İndirmeyi iptal et ve görsel referansını bırak
        imageView.kf.cancelDownloadTask()
        imageView.image = nil
        // Blur / gradient layer kalabilir, hafifler; istersen:
        // gradient.removeFromSuperlayer()
    }
}


private func formatRuntime(_ minutes: Int) -> String {
    let hours = minutes / 60
    let mins = minutes % 60
    return "\(hours)h \(mins)m"
}
