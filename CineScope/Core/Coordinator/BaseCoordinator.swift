//
//  BaseCoordinator.swift
//  CineScope
//
//  Created by Agah Ozdemir on 1.08.2025.
//

import UIKit

class BaseCoordinator: Coordinator {
    var navigationController: UINavigationController

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        fatalError("Start method should be implemented.")
    }
}
