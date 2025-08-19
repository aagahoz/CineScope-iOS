//
//  PersonImageGalleryView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 11.08.2025.
//

import UIKit
import Kingfisher

final class PersonImageGalleryView: UIView {

    private var items: [URL] = []

    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 12
        layout.minimumInteritemSpacing = 12
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.showsHorizontalScrollIndicator = false
        cv.backgroundColor = .clear
        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.contentInset = UIEdgeInsets(top: 0, left: 2, bottom: 0, right: 2)
        cv.register(Cell.self, forCellWithReuseIdentifier: "cell")
        cv.dataSource = self
        cv.delegate = self
        return cv
    }()

    private let titleLabel: UILabel = {
        let l = UILabel()
        l.text = L.PersonDetail.galleryTitle
        l.font = .preferredFont(forTextStyle: .headline)
        l.textColor = PersonDetailPalette.galleryTitleText
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let container = UIVisualEffectView(effect: UIBlurEffect(style: .systemThinMaterial))
    private let stack = UIStackView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    required init?(coder: NSCoder) { super.init(coder: coder); setup() }

    private func setup() {
        container.layer.cornerRadius = 16
        container.clipsToBounds = true
        container.translatesAutoresizingMaskIntoConstraints = false

        stack.axis = .vertical
        stack.spacing = 10
        stack.isLayoutMarginsRelativeArrangement = true
        stack.layoutMargins = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        stack.translatesAutoresizingMaskIntoConstraints = false

        addSubview(container)
        container.contentView.addSubview(stack)
        stack.addArrangedSubview(titleLabel)
        stack.addArrangedSubview(collectionView)

        NSLayoutConstraint.activate([
            container.topAnchor.constraint(equalTo: topAnchor),
            container.leadingAnchor.constraint(equalTo: leadingAnchor),
            container.trailingAnchor.constraint(equalTo: trailingAnchor),
            container.bottomAnchor.constraint(equalTo: bottomAnchor),

            stack.topAnchor.constraint(equalTo: container.contentView.topAnchor),
            stack.leadingAnchor.constraint(equalTo: container.contentView.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: container.contentView.trailingAnchor),
            stack.bottomAnchor.constraint(equalTo: container.contentView.bottomAnchor),

            collectionView.heightAnchor.constraint(equalToConstant: 160)
        ])
    }

    func configure(with urls: [URL]) {
        items = urls
        isHidden = items.isEmpty
        collectionView.reloadData()
    }

    // MARK: - Cell
    private final class Cell: UICollectionViewCell {
        let imageView = UIImageView()
        override init(frame: CGRect) {
            super.init(frame: frame)
            contentView.clipsToBounds = true
            contentView.layer.cornerCurve = .continuous
            contentView.layer.cornerRadius = 12
            contentView.backgroundColor = .secondarySystemBackground

            imageView.contentMode = .scaleAspectFill
            imageView.clipsToBounds = true
            imageView.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview(imageView)

            // subtle border
            contentView.layer.borderWidth = 0.5
            contentView.layer.borderColor = PersonDetailPalette.hairline.withAlphaComponent(0.5).cgColor

            NSLayoutConstraint.activate([
                imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
                imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
                imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
                imageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
            ])
        }
        required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
        override func prepareForReuse() {
            super.prepareForReuse()
            imageView.image = nil
        }
    }
}

extension PersonImageGalleryView: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { items.count }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! PersonImageGalleryView.Cell
        let url = items[indexPath.item]
        cell.imageView.kf.setImage(
            with: url,
            placeholder: UIImage(systemName: "person.fill"),
            options: [.transition(.fade(0.25)), .cacheOriginalImage]
        )
        return cell
    }

    // Kart oranı: 2:3 (kişisel foto oranlarıyla uyumlu)
    func collectionView(_ collectionView: UICollectionView, layout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let height: CGFloat = 160
        let width = height * 2.0 / 3.0
        return CGSize(width: width, height: height)
    }
}
