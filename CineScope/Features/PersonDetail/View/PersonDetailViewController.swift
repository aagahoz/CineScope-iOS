//
//  PersonDetailViewController.swift
//  CineScope
//
//  Created by Agah Ozdemir on 11.08.2025.
//

import UIKit
import Kingfisher

final class PersonDetailViewController: UIViewController {

    // VM
    private let viewModel: PersonDetailViewModel
    var onDisappear: (() -> Void)?

    // UI
    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()

    private let titleLabel = UILabel()
    private let heroRow    = PersonHeroRow()
    private let bioView    = PersonBioView()
    private let linkView   = PersonLinkActionView()
    private let galleryView = PersonImageGalleryView()

    private let spinner = UIActivityIndicatorView(style: .large)

    init(viewModel: PersonDetailViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = L.PersonDetail.title
        view.backgroundColor = PersonDetailPalette.screenBackground
        setupLayout()
        bind()
        viewModel.fetch()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if isMovingFromParent { onDisappear?() }
    }

    private func setupLayout() {
        // Scroll
        scrollView.alwaysBounceVertical = true
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)

        // Content
        contentStack.axis = .vertical
        contentStack.spacing = 16
        contentStack.isLayoutMarginsRelativeArrangement = true
        contentStack.layoutMargins = UIEdgeInsets(top: 16, left: 16, bottom: 32, right: 16)
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentStack)

        // Title
        titleLabel.font = .preferredFont(forTextStyle: .largeTitle).with(weight: .bold)
        titleLabel.textColor = .label
        titleLabel.numberOfLines = 2
        titleLabel.adjustsFontForContentSizeCategory = true

        // Stack
        contentStack.addArrangedSubview(titleLabel)
        contentStack.addArrangedSubview(heroRow)
        contentStack.addArrangedSubview(bioView)
        contentStack.addArrangedSubview(galleryView)
        contentStack.addArrangedSubview(linkView)

        // Spinner
        spinner.hidesWhenStopped = true
        spinner.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(spinner)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentStack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentStack.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),

            spinner.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            spinner.centerYAnchor.constraint(equalTo: view.centerYAnchor),

            heroRow.heightAnchor.constraint(greaterThanOrEqualToConstant: 160)
        ])

        bioView.onToggleExpansion = { [weak self] _ in
            guard let self else { return }
            UIView.animate(withDuration: 0.3,
                           delay: 0,
                           usingSpringWithDamping: 0.85,
                           initialSpringVelocity: 0.5,
                           options: [.curveEaseInOut]) {
                self.view.layoutIfNeeded()
            }
        }
    }

    private func bind() {
        viewModel.onStateChange = { [weak self] state in
            DispatchQueue.main.async {
                guard let self else { return }
                switch state {
                case .idle: break
                case .loading:
                    self.spinner.startAnimating()
                    self.scrollView.isHidden = true
                case .success(let detail):
                    self.spinner.stopAnimating()
                    self.scrollView.isHidden = false

                    let displayTitle = detail.base.name?.trimmedNonEmpty
                    ?? detail.base.originalName?.trimmedNonEmpty
                    ?? L.PersonDetail.title
                    self.titleLabel.text = displayTitle
                    self.title = L.PersonDetail.title

                    self.heroRow.configure(
                        imageURL: detail.base.profileImageURL,
                        birthday: detail.birthday,
                        deathday: detail.deathday,
                        placeOfBirth: detail.placeOfBirth
                    )

                    self.bioView.configure(text: detail.biography)

                    self.linkView.configure(
                        homepage: detail.homepage,
                        imdbId: detail.imdbId
                    )
                case .empty:
                    self.spinner.stopAnimating()
                    self.scrollView.isHidden = false
                    self.titleLabel.text = L.PersonDetail.empty
                    self.heroRow.configure(imageURL: nil, birthday: nil, deathday: nil, placeOfBirth: nil)
                    self.bioView.configure(text: nil)
                    self.linkView.configure(homepage: nil, imdbId: nil)
                case .error(let message):
                    self.spinner.stopAnimating()
                    self.scrollView.isHidden = false
                    self.titleLabel.text = message
                    self.heroRow.configure(imageURL: nil, birthday: nil, deathday: nil, placeOfBirth: nil)
                    self.bioView.configure(text: nil)
                    self.linkView.configure(homepage: nil, imdbId: nil)
                }
            }
        }
        viewModel.onImagesChange = { [weak self] urls in  
                    DispatchQueue.main.async {
                        self?.galleryView.configure(with: urls)
                    }
                }
        
    }
}
