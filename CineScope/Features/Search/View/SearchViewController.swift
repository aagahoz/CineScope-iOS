//
//  SearchViewController.swift
//  CineScope
//
//  Created by Agah Ozdemir on 12.08.2025.
//

import UIKit

final class SearchViewController: UIViewController {

    // MARK: - UI
    private let tableView = UITableView(frame: .zero, style: .plain)
    private let spinner = UIActivityIndicatorView(style: .large)
    private let emptyLabel: UILabel = {
        let l = UILabel()
        l.textAlignment = .center
        l.textColor = SearchPalette.emptyText
        l.numberOfLines = 0
        l.text = L.Search.emptyInitial
        return l
    }()

    private let retryButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle(L.Search.retry, for: .normal)
        b.isHidden = true
        b.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        return b
    }()

    private let searchController = UISearchController(searchResultsController: nil)

    // MARK: - VM / Callbacks
    private let viewModel: SearchViewModel

    var onSelectMovie: ((Int) -> Void)? {
        get { viewModel.onSelectMovie }
        set { viewModel.onSelectMovie = newValue }
    }
    var onSelectPerson: ((Int) -> Void)? {
        get { viewModel.onSelectPerson }
        set { viewModel.onSelectPerson = newValue }
    }

    // MARK: - Debounce
    private var pendingWork: DispatchWorkItem?
    private let debounce: TimeInterval = 0.40

    // MARK: - Tap to dismiss
    private lazy var tapToDismissGR: UITapGestureRecognizer = {
        let gr = UITapGestureRecognizer(target: self, action: #selector(didTapBackground))
        gr.cancelsTouchesInView = false
        gr.delegate = self
        return gr
    }()

    // MARK: - Init
    init(viewModel: SearchViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        title = L.Search.title
        tabBarItem = UITabBarItem(title: L.Search.title, image: UIImage(systemName: "magnifyingglass"), tag: 2)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = SearchPalette.tableBackground
        configureSearchController()
        layout()
        configureTable()
        configureActions()
        bind()
        viewModel.loadRecents()
        tableView.addGestureRecognizer(tapToDismissGR)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        DispatchQueue.main.async {
            self.searchController.searchBar.becomeFirstResponder()
        }
    }

    // MARK: - SearchController
    private func configureSearchController() {
        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.hidesNavigationBarDuringPresentation = false
        searchController.automaticallyShowsCancelButton = true

        let sb = searchController.searchBar
        sb.placeholder = L.Search.placeholder
        sb.delegate = self
        sb.returnKeyType = .search
        sb.autocapitalizationType = .none
        sb.autocorrectionType = .no
        sb.scopeButtonTitles = [L.Search.scopeMovies, L.Search.scopePeople]
        sb.selectedScopeButtonIndex = viewModel.scope.rawValue

        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = true
        definesPresentationContext = true
    }

    // MARK: - Layout
    private func layout() {
        view.addSubview(tableView)
        view.addSubview(spinner)
        view.addSubview(emptyLabel)
        view.addSubview(retryButton)

        tableView.translatesAutoresizingMaskIntoConstraints = false
        spinner.translatesAutoresizingMaskIntoConstraints = false
        emptyLabel.translatesAutoresizingMaskIntoConstraints = false
        retryButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            spinner.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            spinner.centerYAnchor.constraint(equalTo: view.centerYAnchor),

            emptyLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            emptyLabel.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 16),
            emptyLabel.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -16),

            retryButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            retryButton.topAnchor.constraint(equalTo: emptyLabel.bottomAnchor, constant: 12)
        ])
    }

    private func configureTable() {
        tableView.register(SearchResultCell.self, forCellReuseIdentifier: SearchResultCell.reuseID)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.keyboardDismissMode = .onDrag
        tableView.backgroundColor = SearchPalette.tableBackground
        tableView.separatorColor = SearchPalette.separator
    }

    private func configureActions() {
        retryButton.addTarget(self, action: #selector(didTapRetry), for: .touchUpInside)
        retryButton.tintColor = SearchPalette.accent
    }

    // MARK: - Bindings
    private func bind() {
        viewModel.onScopeChange = { [weak self] _ in
            self?.tableView.reloadData()
        }

        viewModel.onLoadingChange = { [weak self] loading in
            guard let self else { return }
            loading ? self.spinner.startAnimating() : self.spinner.stopAnimating()
            // loading sırasında retry button gizli
            self.retryButton.isHidden = true
        }

        viewModel.onResultsChange = { [weak self] in
            self?.tableView.reloadData()
        }

        viewModel.onEmptyMessage = { [weak self] message in
            guard let self else { return }
            self.emptyLabel.text = message
            self.emptyLabel.isHidden = (message == nil)

            // Hata mesajında retry göster
            if let msg = message, msg == L.Search.errorGeneric {
                self.retryButton.isHidden = false
            } else {
                self.retryButton.isHidden = true
            }
        }

        viewModel.onQueryChange = { [weak self] text in
            guard let self else { return }
            if self.searchController.searchBar.text != text {
                self.searchController.searchBar.text = text
            }
        }
    }

    // MARK: - Search triggers
    private func handleSearchTextChange(_ text: String) {
        viewModel.setQuery(text)

        pendingWork?.cancel()
        guard !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return
        }

        let work = DispatchWorkItem { [weak self] in
            self?.viewModel.performSearch()
        }
        pendingWork = work
        DispatchQueue.main.asyncAfter(deadline: .now() + debounce, execute: work)
    }

    // MARK: - Actions
    @objc private func didTapBackground() {
        searchController.searchBar.resignFirstResponder()
        view.endEditing(true)
    }

    @objc private func didTapRetry() {
        // mevcut query ile tekrar dene
        retryButton.isEnabled = false
        viewModel.performSearch()
        // tekrar sonuç geldiğinde onLoadingChange/onEmptyMessage retry'i yönetiyor
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { [weak self] in
            self?.retryButton.isEnabled = true
        }
    }
}

// MARK: - UITableViewDataSource
extension SearchViewController: UITableViewDataSource {
    func tableView(_ tv: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfRows
    }

    func tableView(_ tv: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tv.dequeueReusableCell(withIdentifier: SearchResultCell.reuseID, for: indexPath) as! SearchResultCell

        if viewModel.isShowingRecents {
            let term = viewModel.titleForRow(indexPath.row)
            cell.configureRecent(term: term)
        } else {
            let title = viewModel.titleForRow(indexPath.row)
            let subtitle = viewModel.subtitleForRow(indexPath.row)
            let imagePath = viewModel.imagePathForRow(indexPath.row)
            cell.configure(title: title, subtitle: subtitle, imagePath: imagePath)
        }
        return cell
    }
}

// MARK: - UITableViewDelegate
extension SearchViewController: UITableViewDelegate {
    func tableView(_ tv: UITableView, didSelectRowAt indexPath: IndexPath) {
        tv.deselectRow(at: indexPath, animated: true)
        searchController.searchBar.resignFirstResponder()
        viewModel.didSelectRow(indexPath.row)
    }

    func tableView(_ tableView: UITableView,
                   trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath)
                   -> UISwipeActionsConfiguration? {
        guard viewModel.isShowingRecents else { return nil }
                       let delete = UIContextualAction(style: .destructive, title: L.Search.delete) { [weak self] _,_,done in
            self?.viewModel.deleteRecent(at: indexPath.row)
            done(true)
        }
        delete.backgroundColor = SearchPalette.destructive
        return UISwipeActionsConfiguration(actions: [delete])
    }
}

// MARK: - UISearchResultsUpdating
extension SearchViewController: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        handleSearchTextChange(searchController.searchBar.text ?? "")
    }
}

// MARK: - UISearchBarDelegate
extension SearchViewController: UISearchBarDelegate {
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        pendingWork?.cancel()
        viewModel.performSearch()
    }

    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        pendingWork?.cancel()
        viewModel.setQuery("")
        viewModel.performSearch()
    }

    func searchBar(_ searchBar: UISearchBar, selectedScopeButtonIndexDidChange selectedScope: Int) {
        let scope = SearchScope(rawValue: selectedScope) ?? .movies
        viewModel.setScope(scope)

        let text = searchBar.text ?? ""
        if !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            pendingWork?.cancel()
            viewModel.performSearch()
        }
    }
}

// MARK: - UIGestureRecognizerDelegate
extension SearchViewController: UIGestureRecognizerDelegate {
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        if touch.view is UIControl { return false }
        if let v = touch.view, String(describing: type(of: v)).contains("UISearchBar") {
            return false
        }
        return true
    }
}
