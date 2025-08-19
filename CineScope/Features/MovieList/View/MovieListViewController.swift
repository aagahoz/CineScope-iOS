//
//  MovieListViewController.swift
//  CineScope
//
//  Created by Agah Ozdemir on 1.08.2025.
//

import UIKit
import Kingfisher

final class MovieListViewController: UIViewController, StatefulView {

    // MARK: - Types
    typealias DataType = [MovieListCellViewModel]
    private var isPerformingFullReload = false

    // MARK: - Constants
    private enum Layout {
        static let spacing: CGFloat = 24
        static let pagingCellHeightRatio: CGFloat = 0.75
        static let smoothCellHeight: CGFloat = 140
        static let horizontalInset: CGFloat = 16
        static let verticalInset: CGFloat = 16
    }

    // MARK: - UI
    private lazy var modeControlView: MovieListModeControlView = {
        let view = MovieListModeControlView()
        view.delegate = self
        return view
    }()

    private var collectionView: UICollectionView!
    private let spinnerView = UIActivityIndicatorView(style: .large)

    private lazy var emptyStateLabel: UILabel = {
        let label = UILabel()
        label.text = "No movies available."
        label.textColor = .secondaryLabel
        label.font = .systemFont(ofSize: 18, weight: .medium)
        label.textAlignment = .center
        label.isHidden = true
        return label
    }()

    // MARK: - Properties
    let viewModel: MovieListViewModel
    private var cellViewModels: [MovieListCellViewModel] = []
    private var isPagingMode: Bool = true

    // Prefetch control (basit ve yeterli)
    private var prefetchTasks: [IndexPath: DownloadTask] = [:]

    // MARK: - Init
    init(viewModel: MovieListViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = MovieListPalette.screenBackground
        title = L.MovieList.title
        navigationItem.titleView = modeControlView

        configureCollectionView()
        configureSpinner()
        configureEmptyStateLabel()
        bindViewModel()
        viewModel.fetchMovies()

        // Odaklı modda snap hissini artırır
        collectionView.decelerationRate = .fast
    }
    
   
}

// MARK: - Binding
private extension MovieListViewController {
    func bindViewModel() {
        viewModel.onStateChange = { [weak self] state in
            DispatchQueue.main.async { self?.render(state: state) }
        }

        viewModel.onFavoriteChangedAtIndex = { [weak self] originalIndex in
            guard let self = self else { return }
            guard !self.isPerformingFullReload else { return }
            guard originalIndex < self.viewModel.count else { return }

            let movieID = self.viewModel.movieID(at: originalIndex)
            guard let id = movieID,
                  let newIndex = self.cellViewModels.firstIndex(where: { $0.id == id }) else { return }

            self.cellViewModels[newIndex] = self.viewModel.cellViewModel(atExactIndex: newIndex)

            let ip = IndexPath(item: newIndex, section: 0)
            guard self.collectionView.numberOfItems(inSection: 0) > newIndex else { return }

            UIView.performWithoutAnimation {
                self.collectionView.performBatchUpdates({
                    self.collectionView.reloadItems(at: [ip])
                }, completion: nil)
            }
        }
    }
}

// MARK: - StatefulView
extension MovieListViewController {
    func render(state: ViewState<[MovieListCellViewModel]>) {
        switch state {
        case .idle:
            break
        case .loading:
            spinnerView.startAnimating()
            emptyStateLabel.isHidden = true
        case .success(let data):
            spinnerView.stopAnimating()
            emptyStateLabel.isHidden = true
            isPerformingFullReload = true
            cellViewModels = data
            collectionView.reloadData()
            // reloadData senkron bitiyor ama bir sonraki runloop’ta bayrağı kapatmak daha güvenli
            DispatchQueue.main.async { [weak self] in
                self?.isPerformingFullReload = false
                    }
        case .empty:
            spinnerView.stopAnimating()
            emptyStateLabel.text = "No movies available."
            emptyStateLabel.isHidden = false
        case .error(let message):
            spinnerView.stopAnimating()
            emptyStateLabel.text = message
            emptyStateLabel.isHidden = false
        }
    }
}

// MARK: - UI Setup
private extension MovieListViewController {

    func configureCollectionView() {
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: makeLayout())
        collectionView.backgroundColor = MovieListPalette.collectionBackground
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.prefetchDataSource = self
        collectionView.showsVerticalScrollIndicator = false
        collectionView.register(MovieCollectionViewCell.self, forCellWithReuseIdentifier: MovieCollectionViewCell.identifier)

        view.addSubview(collectionView)
        collectionView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func makeLayout() -> UICollectionViewLayout {
        if isPagingMode {
            // Odaklı (paging)
            let itemSize = NSCollectionLayoutSize(
                widthDimension: .fractionalWidth(1.0),
                heightDimension: .fractionalHeight(1.0)
            )
            let item = NSCollectionLayoutItem(layoutSize: itemSize)

            let groupSize = NSCollectionLayoutSize(
                widthDimension: .fractionalWidth(1.0),
                heightDimension: .fractionalHeight(Layout.pagingCellHeightRatio)
            )
            let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [item])

            let section = NSCollectionLayoutSection(group: group)
            section.interGroupSpacing = Layout.spacing
            section.contentInsets = NSDirectionalEdgeInsets(
                top: Layout.spacing,
                leading: Layout.horizontalInset,
                bottom: Layout.spacing,
                trailing: Layout.horizontalInset
            )
            return UICollectionViewCompositionalLayout(section: section)
        } else {
            // Serbest (flow-like)
            let itemSize = NSCollectionLayoutSize(
                widthDimension: .fractionalWidth(1.0),
                heightDimension: .absolute(Layout.smoothCellHeight)
            )
            let item = NSCollectionLayoutItem(layoutSize: itemSize)

            let groupSize = NSCollectionLayoutSize(
                widthDimension: .fractionalWidth(1.0),
                heightDimension: .absolute(Layout.smoothCellHeight)
            )
            let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [item])

            let section = NSCollectionLayoutSection(group: group)
            section.interGroupSpacing = 12
            section.contentInsets = NSDirectionalEdgeInsets(
                top: 12,
                leading: Layout.horizontalInset,
                bottom: 12,
                trailing: Layout.horizontalInset
            )
            
            return UICollectionViewCompositionalLayout(section: section)
        }
    }

    func configureSpinner() {
        view.addSubview(spinnerView)
        spinnerView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            spinnerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            spinnerView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    func configureEmptyStateLabel() {
        view.addSubview(emptyStateLabel)
        emptyStateLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            emptyStateLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStateLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
}

// MARK: - UICollectionViewDataSource
extension MovieListViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return cellViewModels.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: MovieCollectionViewCell.identifier, for: indexPath) as? MovieCollectionViewCell else {
            return UICollectionViewCell()
        }

        let viewModel = cellViewModels[indexPath.item]
        cell.configure(with: viewModel)
        cell.onFavoriteTapped = { [weak self] in
            self?.viewModel.toggleFavorite(at: indexPath.item)
        }
        return cell
    }
}

// MARK: - UICollectionViewDelegate
extension MovieListViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        viewModel.selectMovie(at: indexPath.item)
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y
        let contentHeight = scrollView.contentSize.height
        let frameHeight = scrollView.frame.height

        let alpha = min(1, offsetY / 100)
        collectionView.backgroundColor = MovieListPalette.collectionBackground.withAlphaComponent(1 - (alpha * 0.1))

        // Son %20'ye geldiyse yeni sayfa iste
        if offsetY > contentHeight - frameHeight * 1.2 {
            viewModel.fetchMovies()
        }
    }

    func scrollViewWillEndDragging(_ scrollView: UIScrollView, withVelocity velocity: CGPoint, targetContentOffset: UnsafeMutablePointer<CGPoint>) {
        guard isPagingMode else { return }

        scrollView.setContentOffset(scrollView.contentOffset, animated: false)

        let collectionViewHeight = collectionView.bounds.height
        let cellHeight = collectionViewHeight * Layout.pagingCellHeightRatio
        let spacing = Layout.spacing
        let fullCellHeight = cellHeight + spacing

        let currentOffsetY = scrollView.contentOffset.y
        let currentIndex = round(currentOffsetY / fullCellHeight)
        let maxIndex = CGFloat(collectionView.numberOfItems(inSection: 0) - 1)

        let targetIndex: CGFloat
        if velocity.y > 0 {
            targetIndex = min(currentIndex + 1, maxIndex)
        } else if velocity.y < 0 {
            targetIndex = max(currentIndex - 1, 0)
        } else {
            targetIndex = currentIndex
        }

        let screenHeight = UIScreen.main.bounds.height
        let dynamicAdjustment: CGFloat = {
            switch screenHeight {
            case 0..<700: return 0
            case 700..<800: return 1
            case 800..<1000: return -10
            default: return 20
            }
        }()

        let safeTop = view.safeAreaInsets.top
        let offsetCorrection = (collectionViewHeight - cellHeight) / 2 - spacing / 2 - Layout.spacing + dynamicAdjustment - (safeTop - 8) / 2
        let newOffsetY = targetIndex * fullCellHeight - offsetCorrection

        collectionView.setContentOffset(CGPoint(x: 0, y: newOffsetY), animated: true)

        let feedbackStyle: UIImpactFeedbackGenerator.FeedbackStyle = {
            if abs(velocity.y) > 1.8 {
                return .rigid
            } else if abs(velocity.y) > 0.5 {
                return .medium
            } else {
                return .light
            }
        }()
        UIImpactFeedbackGenerator(style: feedbackStyle).impactOccurred()

        targetContentOffset.pointee = scrollView.contentOffset
    }
}

// MARK: - Mode Control Delegate
extension MovieListViewController: MovieListModeControlViewDelegate {
    func didChangeMode(to pagingMode: Bool) {
        isPagingMode = pagingMode
        collectionView.setCollectionViewLayout(makeLayout(), animated: true)

        collectionView.performBatchUpdates(nil) { _ in
            self.collectionView.visibleCells.forEach { cell in
                if let movieCell = cell as? MovieCollectionViewCell {
                    movieCell.setNeedsLayout()
                    movieCell.layoutIfNeeded()
                }
            }
        }

        collectionView.reloadData()
    }
}

// MARK: - Prefetching
extension MovieListViewController: UICollectionViewDataSourcePrefetching {
    func collectionView(_ collectionView: UICollectionView, prefetchItemsAt indexPaths: [IndexPath]) {
        let targets: [(IndexPath, URL)] = indexPaths.compactMap { indexPath in
            guard indexPath.item < cellViewModels.count,
                  let url = cellViewModels[indexPath.item].posterURL else { return nil }
            return (indexPath, url)
        }

        let scale = UIScreen.main.scale
        let targetSize = CGSize(width: 200 * scale, height: 300 * scale)
        let processor = DownsamplingImageProcessor(size: targetSize)

        targets.forEach { pair in
            if prefetchTasks[pair.0] != nil { return }

            let task = KingfisherManager.shared.retrieveImage(
                with: pair.1,
                options: [
                    .processor(processor),
                    .backgroundDecode,
                    .cacheOriginalImage,
                    .scaleFactor(UIScreen.main.scale),
                    .keepCurrentImageWhileLoading
                ],
                completionHandler: { _ in }
            )
            prefetchTasks[pair.0] = task
        }
    }

    func collectionView(_ collectionView: UICollectionView, cancelPrefetchingForItemsAt indexPaths: [IndexPath]) {
        indexPaths.forEach { indexPath in
            prefetchTasks[indexPath]?.cancel()
            prefetchTasks.removeValue(forKey: indexPath)
        }
    }
}

extension MovieListViewController {
    func collectionView(_ collectionView: UICollectionView, didEndDisplaying cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        prefetchTasks[indexPath]?.cancel()
        prefetchTasks.removeValue(forKey: indexPath)
    }
}
