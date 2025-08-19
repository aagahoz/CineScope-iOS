//
//  MovieDetailViewController+Stateful.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import UIKit

extension MovieDetailViewController: StatefulView {
    typealias DataType = MovieDetail

    func render(state: ViewState<MovieDetail>) {
        switch state {
        case .idle:
            errorLabel.isHidden = true
            activityIndicator.stopAnimating()

        case .loading:
            errorLabel.isHidden = true
            activityIndicator.startAnimating()

        case .success(let detail):
            activityIndicator.stopAnimating()
            errorLabel.isHidden = true

            backdropView.configure(
                with: detail.backdropURL,
                rating: detail.voteAverage,
                voteCount: detail.voteCount,
                runtime: detail.runtime
            )
            backdropView.isHidden = false

            titleView.configure(
                title: detail.title,
                originalTitle: detail.originalTitle,
                tagline: detail.tagline
            )
            overviewView.configure(with: detail.overview)
            metaInfoView.configure(with: detail, trait: .current)
            genreView.configure(with: detail.genres)
            linkActionView.configure(homepage: detail.homepage, imdbId: detail.imdbId)
            showSection(linkActionView, underline: underline_down, visible: !linkActionView.isHidden)
            updateProductionCompanies(detail.productionCompanies)
        case .empty:
            activityIndicator.stopAnimating()
            errorLabel.text = "No detail available."
            errorLabel.isHidden = false

        case .error(let message):
            activityIndicator.stopAnimating()
            errorLabel.text = message
            errorLabel.isHidden = false
        }
    }
}

