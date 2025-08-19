//
//  SettingsOptionCell.swift
//  CineScope
//
//  Created by Agah Ozdemir on 12.08.2025.
//


import UIKit

final class SettingsOptionCell: UITableViewCell {
    static let reuseID = "SettingsOptionCell"

    private let titleLabel: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 17, weight: .regular)
        l.textColor = SettingsPalette.rowTitle
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let checkmarkView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "checkmark.circle.fill")
        iv.tintColor = SettingsPalette.checkTint
        iv.contentMode = .scaleAspectFit
        iv.setContentHuggingPriority(.required, for: .horizontal)
        iv.setContentCompressionResistancePriority(.required, for: .horizontal)
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    // MARK: - Init
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = SettingsPalette.cellBackground
        contentView.backgroundColor = SettingsPalette.cellBackground
        tintColor = SettingsPalette.accessoryTint
        
        accessoryType = .none
        selectionStyle = .default
       
        contentView.addSubview(titleLabel)
        contentView.addSubview(checkmarkView)

        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            titleLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),

            checkmarkView.leadingAnchor.constraint(greaterThanOrEqualTo: titleLabel.trailingAnchor, constant: 8),
            checkmarkView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            checkmarkView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            checkmarkView.heightAnchor.constraint(equalToConstant: 22),
            checkmarkView.widthAnchor.constraint(equalToConstant: 22),

            contentView.heightAnchor.constraint(greaterThanOrEqualToConstant: 48)
        ])
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    // MARK: - Configure
    func configure(title: String, isSelected: Bool) {
        titleLabel.text = title
        checkmarkView.isHidden = !isSelected
    }
}
