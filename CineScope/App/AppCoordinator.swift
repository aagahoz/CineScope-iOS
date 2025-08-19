//
//  AppCoordinator.swift
//  CineScope
//
//  Created by Agah Ozdemir on 1.08.2025.
//

import UIKit

final class AppCoordinator {
    private let window: UIWindow
    private let tabBarController: UITabBarController

    private var movieListCoordinator: MovieListCoordinator?
    private var favoritesCoordinator: FavoritesCoordinator?
    private var searchCoordinator: SearchCoordinator?
    private var settingsCoordinator: SettingsCoordinator?

    private let movieNav = UINavigationController()
    private let searchNav = UINavigationController()
    private let favoritesNav = UINavigationController()
    private let settingsNav = UINavigationController()

    init(window: UIWindow) {
        self.window = window
        self.tabBarController = UITabBarController()
    }

    func start() {
        ThemeManager.shared.applySavedThemeOnLaunch()

        setupTabBar()
        setupAppearance()
        applyLocalizedTabTitles()

        window.rootViewController = tabBarController
        window.makeKeyAndVisible()
    }

    // MARK: - Setup

    private func setupTabBar() {
        let movieListCoordinator = MovieListCoordinator(navigationController: movieNav)
        let searchCoordinator    = SearchCoordinator(navigationController: searchNav)
        let favoritesCoordinator = FavoritesCoordinator(navigationController: favoritesNav)
        let settingsCoordinator  = SettingsCoordinator(navigationController: settingsNav)

        self.movieListCoordinator  = movieListCoordinator
        self.searchCoordinator     = searchCoordinator
        self.favoritesCoordinator  = favoritesCoordinator
        self.settingsCoordinator   = settingsCoordinator

        movieListCoordinator.start()
        searchCoordinator.start()
        favoritesCoordinator.start()
        settingsCoordinator.start()

        tabBarController.viewControllers = [movieNav, searchNav, favoritesNav, settingsNav]
        tabBarController.selectedIndex = 0
    }

    private func setupAppearance() {
        // TabBar
        let tabBar = tabBarController.tabBar
        let tabAppearance = UITabBarAppearance()
        tabAppearance.configureWithDefaultBackground()
        tabBar.standardAppearance = tabAppearance
        if #available(iOS 15.0, *) {
            tabBar.scrollEdgeAppearance = tabAppearance
        }

        // NavigationBar
        let navAppearance = UINavigationBarAppearance()
        navAppearance.configureWithDefaultBackground()
        [movieNav, searchNav, favoritesNav, settingsNav].forEach { nav in
            nav.navigationBar.standardAppearance = navAppearance
            nav.navigationBar.compactAppearance = navAppearance
            if #available(iOS 15.0, *) {
                nav.navigationBar.scrollEdgeAppearance = navAppearance
            }
        }
    }

    // MARK: - Localization

    private func applyLocalizedTabTitles() {
        movieNav.tabBarItem = UITabBarItem(
            title: L.MovieList.title,
            image: UIImage(systemName: "film"),
            tag: 0
        )
        searchNav.tabBarItem = UITabBarItem(
            title: L.Search.title,
            image: UIImage(systemName: "magnifyingglass"),
            tag: 1
        )
        favoritesNav.tabBarItem = UITabBarItem(
            title: L.Favorites.title,
            image: UIImage(systemName: "heart"),
            tag: 2
        )
        settingsNav.tabBarItem = UITabBarItem(
            title: L.Settings.title,
            image: UIImage(systemName: "gear"),
            tag: 3
        )
    }
}
