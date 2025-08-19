//
//  SearchCoordinator.swift
//  CineScope
//
//  Created by Agah Ozdemir on 12.08.2025.
//

import UIKit

final class SearchCoordinator: Coordinator {

    var navigationController: UINavigationController
    private var childCoordinators: [Coordinator] = []

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        let viewModel = SearchViewModel(service: TMDBNetworkManager.shared)

        let vc = SearchViewController(viewModel: viewModel)

        vc.onSelectMovie = { [weak self] movieID in
            guard let self else { return }
            let detailCoordinator = MovieDetailCoordinator(
                navigationController: self.navigationController,
                movieID: movieID
            )
            self.childCoordinators.append(detailCoordinator)

            detailCoordinator.onFinish = { [weak self, weak detailCoordinator] in
                guard let self, let detailCoordinator else { return }
                self.childCoordinators.removeAll { $0 === detailCoordinator }
            }

            detailCoordinator.start()
        }

        vc.onSelectPerson = { [weak self] personID in
            guard let self else { return }
            let personCoordinator = PersonDetailCoordinator(
                navigationController: self.navigationController,
                personID: personID
            )
            self.childCoordinators.append(personCoordinator)

            personCoordinator.onFinish = { [weak self, weak personCoordinator] in
                guard let self, let personCoordinator else { return }
                self.childCoordinators.removeAll { $0 === personCoordinator }
            }

            personCoordinator.start()
        }

        navigationController.pushViewController(vc, animated: true)
    }
}
