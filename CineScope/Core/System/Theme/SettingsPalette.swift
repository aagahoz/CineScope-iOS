//
//  SettingsPalette.swift
//  CineScope
//
//  Created by Agah Ozdemir on 14.08.2025.
//

import UIKit

enum SettingsPalette {
    private static let CATALOG = "SettingsColors"  

    static var tableBackground: UIColor { color(in: CATALOG, "TableBackground") ?? .systemGroupedBackground }
    static var cellBackground: UIColor { color(in: CATALOG, "CellBackground") ?? .secondarySystemGroupedBackground }

    static var rowTitle: UIColor { color(in: CATALOG, "RowTitle") ?? .label }
    static var sectionHeaderText: UIColor { color(in: CATALOG, "SectionHeaderText") ?? .secondaryLabel }
    static var sectionFooterText: UIColor { color(in: CATALOG, "SectionFooterText") ?? .tertiaryLabel }

    static var checkTint: UIColor { color(in: CATALOG, "CheckTint") ?? .systemBlue }
    static var accessoryTint: UIColor { color(in: CATALOG, "AccessoryTint") ?? .tertiaryLabel }
    static var separator: UIColor { color(in: CATALOG, "Separator") ?? .separator }

    static var destructive: UIColor { color(in: CATALOG, "Destructive") ?? .systemRed }
}
