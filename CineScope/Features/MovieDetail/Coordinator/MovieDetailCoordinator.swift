//
//  MovieDetailCoordinator.swift
//  CineScope
//
//  Created by Agah Ozdemir on 1.08.2025.
//

import UIKit

final class MovieDetailCoordinator: Coordinator {
    let navigationController: UINavigationController
    private let movieID: Int
    var onFinish: (() -> Void)?

    private var childCoordinators: [Coordinator] = []

    init(navigationController: UINavigationController, movieID: Int) {
        self.navigationController = navigationController
        self.movieID = movieID
    }

    func start() {
        start(with: movieID)
    }

    private func start(with movieID: Int) {
        let viewModel = MovieDetailViewModel(movieID: movieID)
        let viewController = MovieDetailViewController(viewModel: viewModel)

        viewModel.didTapRecommendedMovie = { [weak self] newMovieID in
            self?.startChildCoordinator(for: newMovieID)
        }

        viewModel.didTapCastMember = { [weak self] personID in
            self?.startPersonDetailCoordinator(personID: personID)
        }

        viewController.onDisappear = { [weak self] in
            self?.onFinish?()
        }

        navigationController.pushViewController(viewController, animated: true)
    }

    private func startChildCoordinator(for movieID: Int) {
        let childCoordinator = MovieDetailCoordinator(navigationController: navigationController, movieID: movieID)
        childCoordinator.onFinish = { [weak self, weak childCoordinator] in
            if let coordinator = childCoordinator {
                self?.childCoordinators.removeAll { $0 === coordinator }
            }
        }
        childCoordinators.append(childCoordinator)
        childCoordinator.start()
    }
    private func startPersonDetailCoordinator(personID: Int) {
        let child = PersonDetailCoordinator(navigationController: navigationController, personID: personID)
        child.onFinish = { [weak self, weak child] in
            if let child {
                self?.childCoordinators.removeAll { $0 === child }
            }
        }
        childCoordinators.append(child)
        child.start()
    }
}
