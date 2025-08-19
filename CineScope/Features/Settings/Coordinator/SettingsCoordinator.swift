//
//  SettingsCoordinator.swift
//  CineScope
//
//  Created by Agah Ozdemir on 12.08.2025.
//

import UIKit

final class SettingsCoordinator: Coordinator {

    // MARK: - Properties
    var navigationController: UINavigationController
    private var childCoordinators: [Coordinator] = []

    // MARK: - Init
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    // MARK: - Start
    func start() {
        let viewModel = SettingsViewModel()
        let vc = SettingsViewController(viewModel: viewModel)

        viewModel.onThemeChanged = { [weak self] _ in
            guard let self else { return }
        }

        viewModel.onLanguageChanged = { [weak self] _ in
            guard let self else { return }
            let alert = UIAlertController(
                title: L.Settings.languageSectionTitle,
                message: String(localized: "settings_language_changed_message",
                                defaultValue: "Language updated. Some texts may refresh on next launch."),
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: String(localized: "ok"), style: .default))
            self.navigationController.present(alert, animated: true)
        }

        navigationController.pushViewController(vc, animated: true)
    }
}
