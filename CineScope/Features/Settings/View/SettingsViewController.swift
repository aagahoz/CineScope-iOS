//
//  SettingsViewController.swift
//  CineScope
//
//  Created by Agah Ozdemir on 12.08.2025.
//

import UIKit

final class SettingsViewController: UIViewController {

    private let viewModel: SettingsViewModel

    // MARK: - UI
    private lazy var tableView: UITableView = {
        let tv = UITableView(frame: .zero, style: .insetGrouped)
        tv.translatesAutoresizingMaskIntoConstraints = false
        tv.delegate = self
        tv.dataSource = self
        tv.register(SettingsOptionCell.self, forCellReuseIdentifier: SettingsOptionCell.reuseID)
        tv.keyboardDismissMode = .onDrag
        return tv
    }()

    // MARK: - Init
    init(viewModel: SettingsViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        title = L.Settings.title
        tabBarItem = UITabBarItem(title: L.Settings.title, image: UIImage(systemName: "gearshape"), tag: 99)
        navigationItem.largeTitleDisplayMode = .always
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = SettingsPalette.tableBackground
        tableView.backgroundColor = SettingsPalette.tableBackground
        tableView.separatorColor = SettingsPalette.separator

        setupLayout()
        applyBarsAppearance()
    }

    private func setupLayout() {
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }

    private func applyBarsAppearance() {
        let navApp = UINavigationBarAppearance()
        navApp.configureWithDefaultBackground()
        navigationController?.navigationBar.standardAppearance = navApp
        navigationController?.navigationBar.compactAppearance = navApp
        if #available(iOS 15.0, *) {
            navigationController?.navigationBar.scrollEdgeAppearance = navApp
        }
    }

    private func reloadSection(_ section: Int) {
        let rows = tableView.numberOfRows(inSection: section)
        let indexPaths = (0..<rows).map { IndexPath(row: $0, section: section) }
        tableView.reloadRows(at: indexPaths, with: .automatic)
    }
}

// MARK: - UITableViewDataSource
extension SettingsViewController: UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int { 2 }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0: return viewModel.themes.count
        case 1: return viewModel.languages.count
        default: return 0
        }
    }

    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        switch section {
        case 0: return L.Settings.themeSectionTitle
        case 1: return L.Settings.languageSectionTitle
        default: return nil
        }
    }
    
    func tableView(_ tableView: UITableView, willDisplayHeaderView view: UIView, forSection section: Int) {
        (view as? UITableViewHeaderFooterView)?.textLabel?.textColor = SettingsPalette.sectionHeaderText
    }

    func tableView(_ tv: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tv.dequeueReusableCell(withIdentifier: SettingsOptionCell.reuseID, for: indexPath) as! SettingsOptionCell

        switch indexPath.section {
        case 0:
            let theme = viewModel.themes[indexPath.row]
            cell.configure(title: theme.displayName, isSelected: viewModel.isThemeSelected(at: indexPath.row))
        case 1:
            let lang = viewModel.languages[indexPath.row]
            cell.configure(title: lang.displayName, isSelected: viewModel.isLanguageSelected(at: indexPath.row))
        default:
            break
        }
        return cell
    }
}

// MARK: - UITableViewDelegate
extension SettingsViewController: UITableViewDelegate {
    func tableView(_ tv: UITableView, didSelectRowAt indexPath: IndexPath) {
        tv.deselectRow(at: indexPath, animated: true)

        switch indexPath.section {
        case 0:
            viewModel.selectTheme(at: indexPath.row)
            reloadSection(0)
        case 1:
            viewModel.selectLanguage(at: indexPath.row)
            reloadSection(1)
        default:
            break
        }
    }
}
