//
//  MovieTitleView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import UIKit

final class MovieTitleView: UIView {

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFontMetrics(forTextStyle: .largeTitle)
            .scaledFont(for: UIFont.systemFont(ofSize: 30, weight: .bold))
        label.adjustsFontForContentSizeCategory = true
//        label.textColor = MovieDetailPalette.title
        label.textColor = .label
        label.numberOfLines = 0
        label.textAlignment = .center
        label.adjustsFontSizeToFitWidth = true
        label.minimumScaleFactor = 0.85
        return label
    }()
    
    private let originalTitleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = MovieDetailPalette.originalTitle
        label.numberOfLines = 0
        label.textAlignment = .natural
        return label
    }()

    private let taglineLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.italicSystemFont(ofSize: 16)
        label.textColor = MovieDetailPalette.tagline
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()

    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 4
        stack.alignment = .leading
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupLayout()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupLayout() {
        addSubview(stackView)
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(originalTitleLabel)
        stackView.addArrangedSubview(taglineLabel)

        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: topAnchor),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
        ])
    }

    func configure(title: String?, originalTitle: String?, tagline: String?) {
        titleLabel.text = title
        originalTitleLabel.text = originalTitle
        originalTitleLabel.isHidden = (originalTitle == nil || originalTitle == title)
        taglineLabel.text = tagline?.isEmpty == false ? tagline : nil
        taglineLabel.isHidden = tagline?.isEmpty ?? true
    }
}
