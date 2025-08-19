//
//  RecommendedMoviesView+Stateful.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import UIKit

extension RecommendedMoviesView: StatefulView {
    typealias DataType = [MovieRecommendation]

    func render(state: ViewState<[MovieRecommendation]>) {
        switch state {
        case .idle:
            break
        case .loading:
            showLoading()
        case .success(let movies):
            configure(with: movies)
        case .empty:
            showEmpty()
        case .error(let message):
            showError(message)
        }
    }
}
