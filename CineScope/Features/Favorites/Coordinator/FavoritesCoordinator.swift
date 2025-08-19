//
//  FavoritesCoordinator.swift
//  CineScope
//
//  Created by Agah Ozdemir on 1.08.2025.
//

import UIKit

final class FavoritesCoordinator: Coordinator {
    var navigationController: UINavigationController
    private var childCoordinators: [Coordinator] = []

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        let viewModel = FavoritesViewModel()
        viewModel.onShowDetail = { [weak self] movieID in
            guard let self else { return }
            let coordinator = MovieDetailCoordinator(navigationController: self.navigationController, movieID: movieID)
            self.childCoordinators.append(coordinator)

            coordinator.onFinish = { [weak self, weak coordinator] in
                if let coordinator = coordinator {
                    self?.childCoordinators.removeAll { $0 === coordinator }
                }
            }
            coordinator.start()
        }

        let viewController = FavoritesViewController(viewModel: viewModel)
        navigationController.viewControllers = [viewController]
    }
}
