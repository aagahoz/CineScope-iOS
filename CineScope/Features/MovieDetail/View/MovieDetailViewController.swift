//
//  MovieDetailViewController.swift
//  CineScope
//
//  Created by Agah Ozdemir on 1.08.2025.
//

import UIKit

final class MovieDetailViewController: UIViewController, UIScrollViewDelegate {

    // MARK: - Properties
    private let viewModel: MovieDetailViewModel
    var onDisappear: (() -> Void)?

    // MARK: - UI Elements
    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()

    let backdropView = MovieBackdropView()
    let titleView = MovieTitleView()
    let overviewView = MovieOverviewView()
    let watchTrailerView = WatchTrailerView()
    let metaInfoView = MovieMetaInfoView()
    let underline_top = UnderlineView()
    let underline_mid = UnderlineView()
    let underline_mid_down = UnderlineView()
    let underline_down = UnderlineView()

    let recommendedView = RecommendedMoviesView()
    let castView = CastMembersView()
    let genreView = MovieGenreView()
    let linkActionView = MovieLinkActionView()
    let productionStack = UIStackView()
    
    private let favoriteButton = AnimatedFavoriteButton()
    private var currentIsFavorite: Bool = false

    let errorLabel = UILabel()
    let activityIndicator = UIActivityIndicatorView(style: .large)
    
    private var bottomSpacerConstraint: NSLayoutConstraint?
    

    // MARK: - Init
    init(viewModel: MovieDetailViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
        print("☠️ deinit MovieDetailViewController")
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bindViewModel()
        setupFavoriteButton()
        favoriteButton.isEnabled = false
        favoriteButton.isHidden = true
        NotificationCenter.default.addObserver(self, selector: #selector(handleFavoriteToggled(_:)), name: .favoriteToggled, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(handleFavoritesDidChange), name: .favoritesDidChange, object: nil)
        
        viewModel.fetchMovieDetail()
        viewModel.fetchRecommendedMovies()
        viewModel.fetchMovieCredits()
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        if isMovingFromParent {
            tearDownHeavyResources()
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if isMovingFromParent {
            onDisappear?()
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if let id = viewModel.currentDetail?.id {
            let isFav = FavoriteManager.shared.isFavorite(id)
            currentIsFavorite = isFav
            favoriteButton.setFavorite(isFav, animated: false)
        }
    }
    
    override func viewSafeAreaInsetsDidChange() {
        super.viewSafeAreaInsetsDidChange()
        let inset = view.safeAreaInsets.bottom
        bottomSpacerConstraint?.constant = max(32, inset + 16)
    }

    // MARK: - Setup UI
    private func setupUI() {
        view.backgroundColor = MovieDetailPalette.screenBackground
        setupScrollView()
        setupContentStack()
        setupSections()
        setupErrorLabel()
        setupActivityIndicator()
    }

    private func setupScrollView() {
        scrollView.delegate = self
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }

    private func setupContentStack() {
        contentStack.axis = .vertical
        contentStack.spacing = 16
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentStack)

        NSLayoutConstraint.activate([
            contentStack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor),
            contentStack.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])
    }

    private func setupSections() {
        backdropView.isHidden = true
        contentStack.addArrangedSubview(backdropView)
        backdropView.heightAnchor.constraint(equalTo: backdropView.widthAnchor, multiplier: 9.0/16.0).isActive = true

        view.addSubview(favoriteButton)
        favoriteButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            favoriteButton.trailingAnchor.constraint(equalTo: backdropView.trailingAnchor, constant: -16),
            favoriteButton.topAnchor.constraint(equalTo: backdropView.topAnchor, constant: 16),
            favoriteButton.widthAnchor.constraint(equalToConstant: 48),
            favoriteButton.heightAnchor.constraint(equalToConstant: 48)
        ])
        favoriteButton.isHidden = true

        contentStack.addArrangedSubview(titleView)
        contentStack.addArrangedSubview(genreView)
        contentStack.addArrangedSubview(overviewView)
        contentStack.addArrangedSubview(watchTrailerView)
        watchTrailerView.isHidden = true
        contentStack.addArrangedSubview(metaInfoView)
        contentStack.addArrangedSubview(underline_top)

        recommendedView.onMovieTap = { [weak self] movieID in
            self?.viewModel.didTapRecommendedMovie?(movieID)
        }
        contentStack.addArrangedSubview(castView)
        contentStack.addArrangedSubview(underline_mid)

        contentStack.addArrangedSubview(recommendedView)
        contentStack.addArrangedSubview(underline_mid_down)
        castView.onCastTap = { [weak self] personID in
            self?.viewModel.didTapCastMember?(personID)
        }

        productionStack.axis = .vertical
        productionStack.spacing = 12
        contentStack.addArrangedSubview(productionStack)
        contentStack.addArrangedSubview(underline_down)
        contentStack.addArrangedSubview(linkActionView)
        
        let bottomSpacer = UIView()
        bottomSpacer.translatesAutoresizingMaskIntoConstraints = false
        let bottomConstraint = bottomSpacer.heightAnchor.constraint(equalToConstant: 32)
        bottomConstraint.isActive = true
        contentStack.addArrangedSubview(bottomSpacer)
        bottomSpacerConstraint = bottomConstraint
    }
    
    private func setupFavoriteButton() {
            favoriteButton.addTarget(self, action: #selector(didTapFavorite), for: .valueChanged)
        }

    private func setupErrorLabel() {
        errorLabel.textColor = MovieDetailPalette.errorText
        errorLabel.textAlignment = .center
        errorLabel.numberOfLines = 0
        errorLabel.isHidden = true
        errorLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(errorLabel)

        NSLayoutConstraint.activate([
            errorLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            errorLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            errorLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            errorLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
    }

    private func setupActivityIndicator() {
        activityIndicator.hidesWhenStopped = true
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(activityIndicator)

        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    // MARK: - Bind ViewModel
    private func bindViewModel() {
        viewModel.onDetailStateChange = { [weak self] state in
            DispatchQueue.main.async {
                self?.render(state: state)
                guard let self = self else { return }
                switch state {
                case .success(let detail):
                    let isFav = FavoriteManager.shared.isFavorite(detail.id)
                    self.currentIsFavorite = isFav
                    self.favoriteButton.setFavorite(isFav, animated: false)
                    self.favoriteButton.isHidden = false
                    self.favoriteButton.isEnabled = true   // ⬅️ artık aç
                default:
                    break
                }
            }
        }
        viewModel.onRecommendedStateChange = { [weak self] state in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.recommendedView.render(state: state)
                // recommendedView görünürlüğüne göre underline_top'u yönet
                let visible: Bool
                switch state {
                case .success(let list): visible = !list.isEmpty
                case .loading: visible = true
                default: visible = false
                }
                self.showSection(self.recommendedView, underline: self.underline_top, visible: visible)
            }
        }

        viewModel.onCastStateChange = { [weak self] state in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.castView.render(state: state)
                // cast görünürlüğüne göre underline_mid'i yönet
                let visible: Bool
                switch state {
                case .success(let list): visible = !list.isEmpty
                case .loading: visible = true
                default: visible = false
                }
                self.showSection(self.castView, underline: self.underline_mid, visible: visible)
            }
        }
        
        castView.onCastTap = { [weak self] personID in
                self?.viewModel.didTapCastMember?(personID)
            }
        
        overviewView.onToggleExpansion = { [weak self] _ in
            guard let self = self else { return }
            UIView.animate(withDuration: 0.35,
                           delay: 0,
                           usingSpringWithDamping: 0.85,
                           initialSpringVelocity: 0.5,
                           options: [.curveEaseInOut]) {
                self.view.layoutIfNeeded()
            }
        }
        
        viewModel.onTrailerKeyChange = { [weak self] key in
            DispatchQueue.main.async {
                self?.watchTrailerView.configure(youtubeKey: key)
            }
        }
    }

    // MARK: - UIScrollViewDelegate
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y
        backdropView.applyParallax(offsetY: offsetY)
    }

    // MARK: - Production Companies
    func updateProductionCompanies(_ companies: [ProductionCompany]?) {
        productionStack.arrangedSubviews.forEach { $0.removeFromSuperview() }

        guard let companies, !companies.isEmpty else {
            // Production yok → kendisi ve üstündeki ayırıcı gizli
            showSection(productionStack, underline: underline_mid_down, visible: false)
            return
        }

        let titleLabel = UILabel()
        titleLabel.text = L.MovieDetail.productionCompaniesTitle
        titleLabel.font = .preferredFont(forTextStyle: .title3)
        titleLabel.textColor = .label
        titleLabel.setContentHuggingPriority(.required, for: .vertical)
        productionStack.addArrangedSubview(titleLabel)

        for company in companies {
            productionStack.addArrangedSubview(ProductionCompanyCardView(company: company))
        }

        showSection(productionStack, underline: underline_mid_down, visible: true)
    }
    
    func showSection(_ view: UIView, underline: UIView, visible: Bool) {
        view.isHidden = !visible
        underline.isHidden = !visible
    }
    
    private func tearDownHeavyResources() {
        backdropView.unload()

        recommendedView.unloadImagesAndClear()
        castView.unloadImagesAndClear()

        overviewView.stopAnimations()
    }
    
    @objc private func didTapFavorite() {
        // Detay yüklenmeden favori işlemi yapma
        guard let detail = viewModel.currentDetail else {
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
            ToastManager.shared.show(
                message: L.MovieDetail.pleaseWaitLoading,
                type: .warning,
                duration: .short,
                position: .top
            )
            return
        }

        let manager = FavoriteManager.shared
        let id = detail.id

        if manager.isFavorite(id) {
            manager.removeFavorite(id: id)
            currentIsFavorite = false
            ToastManager.shared.show(
                message: L.MovieDetail.removedFromFavorites,
                type: .warning,
                duration: .short,
                position: .top
            )
        } else {
            let movie = Movie(
                id: detail.id,
                title: detail.title,
                originalTitle: detail.originalTitle,
                overview: detail.overview,
                releaseDate: detail.releaseDate,
                posterPath: detail.posterPath,
                backdropPath: detail.backdropPath,
                voteAverage: detail.voteAverage,
                voteCount: detail.voteCount,
                popularity: detail.popularity ?? 0,
                genreIds: detail.genres.map { $0.id },
                adult: detail.adult,
                originalLanguage: detail.originalLanguage,
                video: detail.video ?? false
            )
            manager.addFavorite(movie: movie)
            currentIsFavorite = true
            ToastManager.shared.show(
                message: L.MovieDetail.addedToFavorites,
                type: .success,
                duration: .short,
                position: .top
            )
        }
        favoriteButton.setFavorite(currentIsFavorite)
    }
    
    @objc private func handleFavoriteToggled(_ note: Notification) {
        guard
            let id = note.userInfo?["id"] as? Int,
            let isFav = note.userInfo?["isFavorite"] as? Bool,
            id == viewModel.currentDetail?.id
        else { return }

        if isFav != currentIsFavorite {
            currentIsFavorite = isFav
            favoriteButton.setFavorite(isFav, animated: false)
        }
    }

    @objc private func handleFavoritesDidChange() {
        guard let id = viewModel.currentDetail?.id else { return }
        let isFav = FavoriteManager.shared.isFavorite(id)
        if isFav != currentIsFavorite {
            currentIsFavorite = isFav
            favoriteButton.setFavorite(isFav, animated: false)
        }
    }
}
