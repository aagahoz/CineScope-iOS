//
//  SearchViewModel.swift
//

import Foundation

final class SearchViewModel {

    // MARK: - Outputs
    var onScopeChange: ((SearchScope) -> Void)?
    var onQueryChange: ((String) -> Void)?
    var onLoadingChange: ((Bool) -> Void)?
    var onResultsChange: (() -> Void)?
    var onEmptyMessage: ((String?) -> Void)?

    var onSelectMovie: ((Int) -> Void)?
    var onSelectPerson: ((Int) -> Void)?

    // MARK: - Deps
    private let service: SearchServiceProtocol

    // MARK: - State
    private(set) var scope: SearchScope = .movies
    private(set) var query: String = ""
    private var movieResults: [Movie] = []
    private var personResults: [PersonSearchItem] = []

    // Recents
    private(set) var recentTerms: [String] = []

    private var currentTask: Task<Void, Never>?

    init(service: SearchServiceProtocol) {
        self.service = service
        loadRecents()
    }

    // MARK: - Recents
    func loadRecents() {
        recentTerms = RecentSearchManager.shared.fetch(limit: 10).map { $0.term ?? "" }
        emitOnMain { [weak self] in
            guard let self else { return }
            if self.query.trimmed.isEmpty {
                self.onEmptyMessage?(self.recentTerms.isEmpty ? L.Search.emptyInitial : nil)
                self.onResultsChange?()
            }
        }
    }

    var isShowingRecents: Bool {
        query.trimmed.isEmpty
    }

    func selectRecent(at index: Int) {
        guard recentTerms.indices.contains(index) else { return }
        let term = recentTerms[index]
        setQuery(term)
        performSearch()
    }

    func deleteRecent(at index: Int) {
        guard recentTerms.indices.contains(index) else { return }
        let term = recentTerms[index]
        RecentSearchManager.shared.remove(term: term)
        loadRecents()
    }

    // MARK: - Inputs
    func setScope(_ newScope: SearchScope) {
        guard scope != newScope else { return }
        scope = newScope
        movieResults.removeAll(); personResults.removeAll()

        emitOnMain {
            self.onScopeChange?(newScope)
            self.onResultsChange?()
            self.onEmptyMessage?(self.query.trimmed.isEmpty
                                  ? (self.recentTerms.isEmpty ? L.Search.emptyInitial : nil)
                                  : nil)
        }

        if !query.trimmed.isEmpty { performSearch() }
    }

    func setQuery(_ text: String) {
        query = text
        emitOnMain {
            self.onQueryChange?(text)
        }
        if text.trimmed.isEmpty {
            // boş → sonuçları temizle ve recents göster
            movieResults.removeAll(); personResults.removeAll()
            loadRecents()
            emitOnMain {
                self.onLoadingChange?(false)
            }
        }
    }

    func performSearch() {
        let q = query.trimmed
        guard !q.isEmpty else {
            movieResults.removeAll(); personResults.removeAll()
            loadRecents()
            emitOnMain {
                self.onResultsChange?()
                self.onLoadingChange?(false)
            }
            currentTask?.cancel(); currentTask = nil
            return
        }

        currentTask?.cancel()
        emitOnMain {
            self.onLoadingChange?(true)
            self.onEmptyMessage?(nil)
        }

        currentTask = Task { [weak self] in
            guard let self else { return }
            do {
                switch self.scope {
                case .movies:
                    let res = try await self.service.searchMovies(query: q, page: 1)
                    self.movieResults = self.sortMovies(res.results)
                    self.personResults.removeAll()
                case .people:
                    let res = try await self.service.searchPeople(query: q, page: 1)
                    self.personResults = self.sortPeople(res.results)
                    self.movieResults.removeAll()
                }

                // ✅ Arama başarılı → recent upsert
                RecentSearchManager.shared.upsert(term: q, maxCount: 10)
                self.loadRecents() // cache’i güncel tut

                self.emitOnMain {
                    self.onResultsChange?()
                    let empty = (self.numberOfRows == 0)
                    self.onEmptyMessage?(empty ? "No results." : nil)
                    self.onLoadingChange?(false)
                }
            } catch {
                self.movieResults.removeAll()
                self.personResults.removeAll()
                self.emitOnMain {
                    self.onResultsChange?()
                    self.onEmptyMessage?("Something went wrong.")
                    self.onLoadingChange?(false)
                }
            }
        }
    }

    // MARK: - Sorting
    private func sortMovies(_ items: [Movie]) -> [Movie] {
        items.sorted {
            if $0.popularity != $1.popularity { return $0.popularity > $1.popularity }
            if $0.voteAverage != $1.voteAverage { return $0.voteAverage > $1.voteAverage }
            return $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending
        }
    }

    private func sortPeople(_ items: [PersonSearchItem]) -> [PersonSearchItem] {
        items.sorted {
            let p0 = $0.popularity ?? 0, p1 = $1.popularity ?? 0
            if p0 != p1 { return p0 > p1 }
            return $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending
        }
    }

    // MARK: - Accessors (VC)
    var numberOfRows: Int {
        if isShowingRecents { return recentTerms.count }
        switch scope {
        case .movies: return movieResults.count
        case .people: return personResults.count
        }
    }

    func titleForRow(_ index: Int) -> String {
        if isShowingRecents {
            return recentTerms.indices.contains(index) ? recentTerms[index] : ""
        }
        switch scope {
        case .movies:
            guard movieResults.indices.contains(index) else { return "" }
            return movieResults[index].title
        case .people:
            guard personResults.indices.contains(index) else { return "" }
            return personResults[index].name
        }
    }

    func subtitleForRow(_ index: Int) -> String? {
        if isShowingRecents { return L.Search.recentSubtitle } // ör: "Recent search"
        switch scope {
        case .movies:
            guard movieResults.indices.contains(index) else { return nil }
            let m = movieResults[index]
            let year = m.releaseDate.split(separator: "-").first.map(String.init) ?? ""
            let vote = String(format: "%.1f", m.voteAverage)
            return [year.isEmpty ? nil : year, "⭐️ \(vote)"].compactMap { $0 }.joined(separator: "  •  ")
        case .people:
            guard personResults.indices.contains(index) else { return nil }
            let p = personResults[index]
            if let first = p.knownFor?.first {
                return first.title ?? first.originalTitle ?? first.name ?? p.knownForDepartment
            }
            return p.knownForDepartment
        }
    }

    func imagePathForRow(_ index: Int) -> String? {
        if isShowingRecents { return nil }
        switch scope {
        case .movies:
            return movieResults.indices.contains(index) ? movieResults[index].posterPath : nil
        case .people:
            return personResults.indices.contains(index) ? personResults[index].profilePath : nil
        }
    }

    func didSelectRow(_ index: Int) {
        if isShowingRecents {
            selectRecent(at: index)
            return
        }
        switch scope {
        case .movies:
            guard movieResults.indices.contains(index) else { return }
            onSelectMovie?(movieResults[index].id)
        case .people:
            guard personResults.indices.contains(index) else { return }
            onSelectPerson?(personResults[index].id)
        }
    }

    // MARK: - Helpers
    private func emitOnMain(_ block: @escaping @MainActor () -> Void) {
        Task { await MainActor.run { block() } }
    }
}
