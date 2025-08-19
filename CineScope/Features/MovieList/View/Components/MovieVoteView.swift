//
//  MovieVoteView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 6.08.2025.
//

import UIKit

final class MovieVoteView: UIView {

    private let label: UILabel = {
        let lbl = UILabel()
        lbl.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        lbl.textColor = .white
        lbl.numberOfLines = 1
        return lbl
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(average: Double, count: Int) {
        let starImage = UIImage(systemName: "star.fill")?
            .withTintColor(.systemYellow, renderingMode: .alwaysOriginal)

        let attachment = NSTextAttachment()
        attachment.image = starImage
        attachment.bounds = CGRect(x: 0, y: -1.5, width: 14, height: 14)

        let attributed = NSMutableAttributedString(attachment: attachment)

        let averageString = NSAttributedString(string: " \(String(format: "%.1f", average)) ", attributes: [.foregroundColor: MovieListPalette.voteText])

        let countString = NSAttributedString(string: "(\(count))",
                                             attributes: [.foregroundColor: MovieListPalette.voteCountText])

        attributed.append(averageString)
        attributed.append(countString)

        label.attributedText = attributed
    }

    private func setup() {
        addSubview(label)
        label.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: topAnchor),
            label.bottomAnchor.constraint(equalTo: bottomAnchor),
            label.leadingAnchor.constraint(equalTo: leadingAnchor),
            label.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
    }
}
