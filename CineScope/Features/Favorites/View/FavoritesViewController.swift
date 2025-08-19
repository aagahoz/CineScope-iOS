//
//  FavoritesViewController.swift
//  CineScope
//
//  Created by Agah Ozdemir on 1.08.2025.
//

import UIKit

final class FavoritesViewController: UIViewController, StatefulView {

    typealias DataType = [MovieListCellViewModel]

    // MARK: - Properties
    private let viewModel: FavoritesViewModel
    private var favorites: [MovieListCellViewModel] = []

    private var collectionView: UICollectionView!
    private let spinner = UIActivityIndicatorView(style: .large)
    private let emptyLabel: UILabel = {
        let label = UILabel()
        label.text = L.Favorites.empty
        label.font = .systemFont(ofSize: 18, weight: .medium)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        label.isHidden = true
        return label
    }()

    // MARK: - Init
    init(viewModel: FavoritesViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = L.Favorites.title
        setupCollectionView()
        setupUI()
        setupNavItems()
        bindViewModel()
        viewModel.fetchFavorites()

        NotificationCenter.default.addObserver(self, selector: #selector(handleFavoriteToggle(_:)),
                                               name: .favoriteToggled, object: nil)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        viewModel.fetchFavorites()
    }
    
    // MARK: - Nav Items (Menu)
    private func setupNavItems() {
        let menuButton = UIBarButtonItem(
            image: UIImage(systemName: "ellipsis.circle"),
            style: .plain,
            target: nil,
            action: nil
        )
        menuButton.menu = makeTopMenu()
        menuButton.primaryAction = nil
        navigationItem.rightBarButtonItem = menuButton
    }

    private func makeTopMenu() -> UIMenu {
        // Yeni: Zaman bazlı
        let sortByRecent = UIAction(
            title: L.Favorites.sortByRecent,
            image: UIImage(systemName: "clock.arrow.circlepath")
        ) { [weak self] _ in
            self?.viewModel.setSort(.recent)
        }

        let sortByOldest = UIAction(
            title: L.Favorites.sortByOldest,
            image: UIImage(systemName: "clock")
        ) { [weak self] _ in
            self?.viewModel.setSort(.oldest)
        }

        // Mevcutlar
        let sortByTitle = UIAction(title: L.Favorites.sortByTitle, image: UIImage(systemName: "textformat")) { [weak self] _ in
            self?.viewModel.setSort(.title)
        }
        let sortByRating = UIAction(title: L.Favorites.sortByRating, image: UIImage(systemName: "star")) { [weak self] _ in
            self?.viewModel.setSort(.rating)
        }
        let sortByPopularity = UIAction(title: L.Favorites.sortByPopularity, image: UIImage(systemName: "flame")) { [weak self] _ in
            self?.viewModel.setSort(.popularity)
        }

        // Zaman seçeneklerini başa koymak mantıklı
        let sortMenu = UIMenu(
            title: L.Favorites.sortMenuTitle,
            options: .displayInline,
            children: [sortByRecent, sortByOldest, sortByTitle, sortByRating, sortByPopularity]
        )

        let clearAll = UIAction(
            title: L.Favorites.clearAll,
            image: UIImage(systemName: "trash"),
            attributes: [.destructive]
        ) { [weak self] _ in
            self?.confirmClearAll()
        }

        return UIMenu(title: "", image: UIImage(systemName: "ellipsis.circle"), children: [sortMenu, clearAll])
    }

    private func confirmClearAll() {
        let count = favorites.count
        guard count > 0 else { return }

        let alert = UIAlertController(title: L.Favorites.clearAllConfirmTitle,
                                      message: L.Favorites.clearAllConfirmMessage(count),
                                      preferredStyle: .actionSheet)

        alert.addAction(UIAlertAction(title: L.Favorites.clearAll, style: .destructive) { [weak self] _ in
            guard let self else { return }
            UIImpactFeedbackGenerator(style: .medium).impactOccurred()
            let deleted = self.viewModel.clearAllFavorites()
            self.favorites.removeAll()
            self.collectionView.reloadData()
            self.emptyLabel.isHidden = false
        })

        alert.addAction(UIAlertAction(title: L.Favorites.cancel, style: .cancel, handler: nil))

        // iPad için popover anchoring
        if let pop = alert.popoverPresentationController, let barButton = navigationItem.rightBarButtonItem {
            pop.barButtonItem = barButton
        }

        present(alert, animated: true)
    }

    // MARK: - ViewModel Binding
    private func bindViewModel() {
        viewModel.onStateChange = { [weak self] state in
            DispatchQueue.main.async {
                self?.render(state: state)
            }
        }
    }

    func render(state: ViewState<[MovieListCellViewModel]>) {
        switch state {
        case .idle:
            break
        case .loading:
            spinner.startAnimating()
            emptyLabel.isHidden = true
        case .success(let items):
            spinner.stopAnimating()
            emptyLabel.isHidden = true
            favorites = items
            collectionView.reloadData()
        case .empty:
            spinner.stopAnimating()
            emptyLabel.isHidden = false
        case .error(_):
            spinner.stopAnimating()
            emptyLabel.text = L.Favorites.errorGeneric
            emptyLabel.isHidden = false
        }
    }

    // MARK: - UI Setup
    private func setupUI() {
        view.addSubview(spinner)
        view.addSubview(emptyLabel)
        spinner.translatesAutoresizingMaskIntoConstraints = false
        emptyLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            spinner.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            spinner.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            emptyLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    private func setupCollectionView() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 12
        layout.sectionInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
        layout.itemSize = CGSize(width: view.frame.width - 32, height: 140)

        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = .systemBackground
        collectionView.register(MovieCollectionViewCell.self,
                                forCellWithReuseIdentifier: MovieCollectionViewCell.identifier)
        collectionView.dataSource = self
        collectionView.delegate = self

        view.addSubview(collectionView)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }

    // MARK: - Notifications
    @objc private func refreshFavorites() {
        viewModel.fetchFavorites()
    }

    @objc private func handleFavoriteToggle(_ note: Notification) {
        guard
            let id = note.userInfo?["id"] as? Int,
            let isFav = note.userInfo?["isFavorite"] as? Bool
        else { return }

        guard isViewLoaded, view.window != nil else { return }

        if !isFav {
            if let idx = favorites.firstIndex(where: { $0.id == id }) {
                let indexPath = IndexPath(item: idx, section: 0)
                favorites.remove(at: idx)
                collectionView.performBatchUpdates({
                    collectionView.deleteItems(at: [indexPath])
                }, completion: { [weak self] _ in
                    self?.emptyLabel.isHidden = !(self?.favorites.isEmpty ?? true)
                })
            }
        } else {
            viewModel.fetchFavorites()
        }
    }
}

// MARK: - UICollectionViewDataSource
extension FavoritesViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        favorites.count
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: MovieCollectionViewCell.identifier,
            for: indexPath
        ) as? MovieCollectionViewCell else {
            return UICollectionViewCell()
        }
        let vm = favorites[indexPath.item]
        cell.configure(with: vm)

        cell.onFavoriteTapped = { [weak self] in
            guard let self = self else { return }
            FavoriteManager.shared.removeFavorite(id: vm.id)
        }

        return cell
    }
}

// MARK: - UICollectionViewDelegate
extension FavoritesViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        viewModel.selectMovie(at: indexPath.item, in: favorites)
    }
}
