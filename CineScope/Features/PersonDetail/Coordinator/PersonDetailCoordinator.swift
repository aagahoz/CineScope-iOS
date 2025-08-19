//
//  PersonDetailCoordinator.swift
//  CineScope
//
//  Created by Agah Ozdemir on 11.08.2025.
//

import UIKit

final class PersonDetailCoordinator: Coordinator {
    let navigationController: UINavigationController
    private let personID: Int
    var onFinish: (() -> Void)?

    init(navigationController: UINavigationController, personID: Int) {
        self.navigationController = navigationController
        self.personID = personID
    }

    func start() {
        let viewModel = PersonDetailViewModel(personID: personID)
        let viewController = PersonDetailViewController(viewModel: viewModel)

        viewController.onDisappear = { [weak self] in
            self?.onFinish?()
        }

        navigationController.pushViewController(viewController, animated: true)
    }
}
