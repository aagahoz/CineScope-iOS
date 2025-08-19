//
//  ProductionCompanyCardView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 7.08.2025.
//

import UIKit
import Kingfisher

final class ProductionCompanyCardView: UIVisualEffectView {

    // MARK: - Init
    init(company: ProductionCompany) {
        super.init(effect: UIBlurEffect(style: .systemUltraThinMaterialLight))
        setupView(with: company)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup
    private func setupView(with company: ProductionCompany) {
        layer.cornerRadius = 14
        clipsToBounds = true
        translatesAutoresizingMaskIntoConstraints = false

        contentView.layoutMargins = UIEdgeInsets(top: 0, left: 12, bottom: 0, right: 12)

        // Logo
        let logoImageView = UIImageView()
        logoImageView.contentMode = .scaleAspectFit
        logoImageView.clipsToBounds = true
        logoImageView.translatesAutoresizingMaskIntoConstraints = false
        logoImageView.tintColor = .label

        if let logoPath = company.logoPath {
            let url = URL(string: "https://image.tmdb.org/t/p/w200\(logoPath)")
            logoImageView.kf.setImage(with: url)
        } else {
            let fallbackLabel = UILabel()
            fallbackLabel.text = String(company.name.prefix(1)).uppercased()
            fallbackLabel.font = .boldSystemFont(ofSize: 18)
            fallbackLabel.textColor = .secondaryLabel
            fallbackLabel.textAlignment = .center
            fallbackLabel.frame = CGRect(x: 0, y: 0, width: 40, height: 40)
            logoImageView.image = fallbackLabel.asImage()
        }

        let logoContainer = UIView()
        logoContainer.translatesAutoresizingMaskIntoConstraints = false
        logoContainer.layer.cornerRadius = 10
        logoContainer.clipsToBounds = true
        logoContainer.backgroundColor = UIColor.systemFill.withAlphaComponent(0.1)
        logoContainer.addSubview(logoImageView)

        NSLayoutConstraint.activate([
            logoImageView.topAnchor.constraint(equalTo: logoContainer.topAnchor, constant: 6),
            logoImageView.bottomAnchor.constraint(equalTo: logoContainer.bottomAnchor, constant: -6),
            logoImageView.leadingAnchor.constraint(equalTo: logoContainer.leadingAnchor, constant: 8),
            logoImageView.trailingAnchor.constraint(equalTo: logoContainer.trailingAnchor, constant: -8),
            logoContainer.widthAnchor.constraint(equalToConstant: 48),
            logoContainer.heightAnchor.constraint(equalToConstant: 48)
        ])

        // Labels
        let nameLabel = UILabel()
        nameLabel.text = company.name
        nameLabel.font = .systemFont(ofSize: 14, weight: .semibold)
        nameLabel.textColor = .label
        nameLabel.numberOfLines = 1

        let countryLabel = UILabel()
        if let flag = CountryMeta.flags[company.originCountry] {
            countryLabel.text = "\(flag) \(company.originCountry)"
        } else {
            let config = UIImage.SymbolConfiguration(pointSize: 12, weight: .regular)
            let image = UIImage(systemName: "globe.americas", withConfiguration: config)
            let attachment = NSTextAttachment(image: image ?? UIImage())
            let attributedString = NSMutableAttributedString(attachment: attachment)
            attributedString.append(NSAttributedString(string: " \(company.originCountry)"))
            countryLabel.attributedText = attributedString
        }
        countryLabel.font = .systemFont(ofSize: 12)
        countryLabel.textColor = .secondaryLabel
        countryLabel.textAlignment = .left

        let infoStack = UIStackView(arrangedSubviews: [nameLabel, countryLabel])
        infoStack.axis = .vertical
        infoStack.alignment = .leading
        infoStack.spacing = 4
        infoStack.translatesAutoresizingMaskIntoConstraints = false

        let row = UIStackView(arrangedSubviews: [logoContainer, infoStack])
        row.axis = .horizontal
        row.alignment = .center
        row.spacing = 12
        row.translatesAutoresizingMaskIntoConstraints = false

        contentView.addSubview(row)
        NSLayoutConstraint.activate([
            row.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            row.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10),
            row.leadingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.leadingAnchor),
            row.trailingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.trailingAnchor)
        ])

        // Soft shadow
        layer.shadowColor = UIColor.label.cgColor
        layer.shadowOpacity = 0.06
        layer.shadowOffset = CGSize(width: 0, height: 2)
        layer.shadowRadius = 4
    }
}

private extension UILabel {
    func asImage() -> UIImage? {
        UIGraphicsBeginImageContextWithOptions(bounds.size, false, 0.0)
        drawHierarchy(in: bounds, afterScreenUpdates: true)
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return image
    }
}
