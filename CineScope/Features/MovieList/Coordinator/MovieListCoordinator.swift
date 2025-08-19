//
//  MovieListCoordinator.swift
//  CineScope
//
//  Created by Agah Ozdemir on 1.08.2025.
//

import UIKit

final class MovieListCoordinator: Coordinator {

    var navigationController: UINavigationController
    private var childCoordinators: [Coordinator] = []

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
            let viewModel = MovieListViewModel()
            viewModel.onShowDetail = { [weak self] movieID in
                guard let self else { return }
                let detailCoordinator = MovieDetailCoordinator(navigationController: self.navigationController, movieID: movieID)
                self.childCoordinators.append(detailCoordinator)
                detailCoordinator.onFinish = { [weak self, weak detailCoordinator] in
                    if let coordinator = detailCoordinator {
                        self?.childCoordinators.removeAll { $0 === coordinator }
                    }
                }
                detailCoordinator.start()
            }

            let vc = MovieListViewController(viewModel: viewModel)
            navigationController.pushViewController(vc, animated: true)
        }
}
