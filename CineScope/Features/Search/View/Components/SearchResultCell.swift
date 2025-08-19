//
//  SearchResultCell.swift
//  CineScope
//
//  Created by Agah Ozdemir on 12.08.2025.
//

import UIKit
import Kingfisher

final class SearchResultCell: UITableViewCell {
    static let reuseID = "SearchResultCell"

    private let posterImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 6
        iv.backgroundColor = .secondarySystemBackground
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    private let titleLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .systemFont(ofSize: 16, weight: .semibold)
        lbl.numberOfLines = 1
        lbl.textColor = SearchPalette.resultTitle
        return lbl
    }()

    private let subtitleLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .systemFont(ofSize: 14)
        lbl.textColor = SearchPalette.resultSubtitle
        lbl.numberOfLines = 1
        return lbl
    }()

    private let stackView: UIStackView = {
        let sv = UIStackView()
        sv.axis = .vertical
        sv.spacing = 4
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        accessoryType = .disclosureIndicator
        setupLayout()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func prepareForReuse() {
        super.prepareForReuse()
        posterImageView.kf.cancelDownloadTask()
        posterImageView.image = nil
        titleLabel.text = nil
        subtitleLabel.text = nil
    }

    private func setupLayout() {
        backgroundColor = SearchPalette.cellBackground
        contentView.backgroundColor = SearchPalette.cellBackground
        contentView.addSubview(posterImageView)
        contentView.addSubview(stackView)

        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(subtitleLabel)

        NSLayoutConstraint.activate([
            posterImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            posterImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            posterImageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            posterImageView.widthAnchor.constraint(equalToConstant: 60),
            posterImageView.heightAnchor.constraint(equalToConstant: 90),

            stackView.leadingAnchor.constraint(equalTo: posterImageView.trailingAnchor, constant: 12),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            stackView.centerYAnchor.constraint(equalTo: posterImageView.centerYAnchor)
        ])
    }
    
    func configureRecent(term: String) {
        titleLabel.text = term
        subtitleLabel.text = L.Search.recentSubtitle

        // Sembol görüntüle
        let cfg = UIImage.SymbolConfiguration(pointSize: 22, weight: .regular)
        posterImageView.image = UIImage(systemName: "clock.fill", withConfiguration: cfg)
        posterImageView.tintColor = SearchPalette.recentIconTint
        posterImageView.backgroundColor = .clear
        posterImageView.contentMode = .center
    }

    func configure(title: String?, subtitle: String?, imagePath: String?) {
        titleLabel.text = title
        subtitleLabel.text = subtitle

        let targetSize = posterImageView.bounds.size.nonZero(or: CGSize(width: 60, height: 90))
        let placeholder = UIImage.initialPlaceholder(for: title ?? "-", size: targetSize)

        if let imagePath,
           let url = TMDBNetworkManager.makeImageURL(path: imagePath, size: .w185) {
            posterImageView.kf.setImage(
                with: url,
                placeholder: placeholder,
                options: [.transition(.fade(0.2))]
            )
        } else {
            posterImageView.image = placeholder
        }
        
        posterImageView.contentMode = .scaleAspectFill
        posterImageView.backgroundColor = SearchPalette.posterPlaceholderBackground
    }
}
