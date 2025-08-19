//
//  MovieLinkActionView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 7.08.2025.
//

import UIKit
import SafariServices

final class MovieLinkActionView: UIView {

    // MARK: - Properties
    private var homepageURL: URL?
    private var imdbURL: URL?

    // MARK: - UI
    private let blurBackground: UIVisualEffectView = {
        let blur = UIBlurEffect(style: .systemUltraThinMaterial)
        let view = UIVisualEffectView(effect: blur)
        view.layer.cornerRadius = 12
        view.clipsToBounds = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let iconView: UIImageView = {
        let iv = UIImageView(image: UIImage(systemName: "link.circle.fill"))
        iv.tintColor = MovieDetailPalette.linkIcon
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.setContentHuggingPriority(.required, for: .horizontal)
        return iv
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = L.MovieDetail.linksTitle
        label.font = .preferredFont(forTextStyle: .callout)
        label.textColor = MovieDetailPalette.linkTitle
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // chip butonları
    private lazy var websiteButton: UIButton = makeChipButton(title: L.MovieDetail.linkOfficialChip, systemImage: "globe")
    private lazy var imdbButton: UIButton   = makeChipButton(title: L.MovieDetail.linkImdbChip, systemImage: "film")

    private let leftStack: UIStackView = {
        let s = UIStackView()
        s.axis = .horizontal
        s.alignment = .center
        s.spacing = 8
        s.translatesAutoresizingMaskIntoConstraints = false
        return s
    }()

    private let chipsStack: UIStackView = {
        let s = UIStackView()
        s.axis = .horizontal
        s.alignment = .center
        s.spacing = 8
        s.distribution = .fillProportionally
        s.translatesAutoresizingMaskIntoConstraints = false
        return s
    }()

    private let rootStack: UIStackView = {
        let s = UIStackView()
        s.axis = .horizontal
        s.alignment = .center
        s.distribution = .fill
        s.spacing = 12
        s.translatesAutoresizingMaskIntoConstraints = false
        return s
    }()

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        isHidden = true
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup
    private func setupUI() {
        addSubview(blurBackground)
        blurBackground.contentView.addSubview(rootStack)

        leftStack.addArrangedSubview(iconView)
        leftStack.addArrangedSubview(titleLabel)

        rootStack.addArrangedSubview(leftStack)
        rootStack.addArrangedSubview(chipsStack)

        // context menu (kopyalama) için interaction
        if #available(iOS 13.0, *) {
            addInteraction(UIContextMenuInteraction(delegate: self))
        }

        NSLayoutConstraint.activate([
            blurBackground.topAnchor.constraint(equalTo: topAnchor),
            blurBackground.bottomAnchor.constraint(equalTo: bottomAnchor),
            blurBackground.leadingAnchor.constraint(equalTo: leadingAnchor),
            blurBackground.trailingAnchor.constraint(equalTo: trailingAnchor),

            rootStack.topAnchor.constraint(equalTo: blurBackground.topAnchor, constant: 10),
            rootStack.bottomAnchor.constraint(equalTo: blurBackground.bottomAnchor, constant: -10),
            rootStack.leadingAnchor.constraint(equalTo: blurBackground.leadingAnchor, constant: 14),
            rootStack.trailingAnchor.constraint(equalTo: blurBackground.trailingAnchor, constant: -14),

            iconView.widthAnchor.constraint(equalToConstant: 22),
            iconView.heightAnchor.constraint(equalToConstant: 22)
        ])

        // Buton hedefleri
        websiteButton.addTarget(self, action: #selector(openWebsite), for: .touchUpInside)
        imdbButton.addTarget(self, action: #selector(openIMDB), for: .touchUpInside)

        // Erişilebilirlik
        isAccessibilityElement = false
        leftStack.isAccessibilityElement = true
    }

    private func makeChipButton(title: String, systemImage: String) -> UIButton {
        let btn = UIButton(type: .system)
        btn.setTitle(" \(title)", for: .normal)
        btn.setImage(UIImage(systemName: systemImage), for: .normal)
        btn.tintColor = MovieDetailPalette.chipText
        btn.setTitleColor(MovieDetailPalette.chipText, for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 13, weight: .semibold)
        btn.contentEdgeInsets = UIEdgeInsets(top: 6, left: 10, bottom: 6, right: 10)
        btn.layer.cornerRadius = 10
        btn.layer.masksToBounds = true
        btn.backgroundColor = MovieDetailPalette.chipBackground
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.heightAnchor.constraint(greaterThanOrEqualToConstant: 30).isActive = true
        return btn
    }

    // MARK: - Config
    func configure(homepage: String?, imdbId: String?) {
        // mevcut butonları kaldır
        chipsStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        homepageURL = nil
        imdbURL = nil

        var visibleChips = 0

        if let homepage, let url = URL(string: homepage) {
            homepageURL = url
            chipsStack.addArrangedSubview(websiteButton)
            visibleChips += 1
        }

        if let imdbId, let url = URL(string: "https://www.imdb.com/title/\(imdbId)") {
            imdbURL = url
            chipsStack.addArrangedSubview(imdbButton)
            visibleChips += 1
        }
        
        isHidden = visibleChips == 0
        isUserInteractionEnabled = visibleChips > 0
        accessibilityElementsHidden = visibleChips == 0
    }

    // MARK: - Actions
    @objc private func openWebsite() { open(url: homepageURL) }
    @objc private func openIMDB()    { open(url: imdbURL) }

    private func open(url: URL?) {
        guard let url else { return }
        UIImpactFeedbackGenerator(style: .soft).impactOccurred()
        animateTap()

        // tercihen uygulama içi aç
        if let topVC = UIApplication.shared.connectedScenes
            .compactMap({ ($0 as? UIWindowScene)?.keyWindow?.rootViewController })
            .first?.topMostViewController() {

            let safari = SFSafariViewController(url: url)
            safari.modalPresentationStyle = .formSheet
            topVC.present(safari, animated: true)
        } else {
            // fallback
            UIApplication.shared.open(url)
        }
    }

    private func animateTap() {
        UIView.animate(withDuration: 0.12, animations: {
            self.transform = CGAffineTransform(scaleX: 0.98, y: 0.98)
        }) { _ in
            UIView.animate(withDuration: 0.12) {
                self.transform = .identity
            }
        }
    }
}

// MARK: - Context Menu (Copy Link)
@available(iOS 13.0, *)
extension MovieLinkActionView: UIContextMenuInteractionDelegate {
    func contextMenuInteraction(_ interaction: UIContextMenuInteraction,
                                configurationForMenuAtLocation location: CGPoint) -> UIContextMenuConfiguration? {

        guard homepageURL != nil || imdbURL != nil else { return nil }

        return UIContextMenuConfiguration(identifier: nil, previewProvider: nil) { _ in
            var actions: [UIAction] = []

            if let url = self.homepageURL {
                actions.append(UIAction(title: L.MovieDetail.menuCopyOfficial,
                                        image: UIImage(systemName: "doc.on.doc")) { _ in
                    UIPasteboard.general.string = url.absoluteString
                    UIImpactFeedbackGenerator(style: .light).impactOccurred()
                })
            }

            if let url = self.imdbURL {
                actions.append(UIAction(title: L.MovieDetail.menuCopyIMDb,
                                        image: UIImage(systemName: "doc.on.doc")) { _ in
                    UIPasteboard.general.string = url.absoluteString
                    UIImpactFeedbackGenerator(style: .light).impactOccurred()
                })
            }

            return UIMenu(title: "", children: actions)
        }
    }
}
