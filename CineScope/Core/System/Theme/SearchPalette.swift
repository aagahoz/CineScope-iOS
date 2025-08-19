//
//  SearchPalette.swift
//  CineScope
//
//  Created by Agah Ozdemir on 14.08.2025.
//

import UIKit

enum SearchPalette {
    private static let CATALOG = "SearchColors" 

    // Zeminler
    static var tableBackground: UIColor { color(in: CATALOG, "TableBackground") ?? .systemBackground }
    static var cellBackground: UIColor { color(in: CATALOG, "CellBackground") ?? .secondarySystemBackground }
    static var separator: UIColor { color(in: CATALOG, "Separator") ?? .separator }

    // İçerik
    static var resultTitle: UIColor { color(in: CATALOG, "ResultTitle") ?? .label }
    static var resultSubtitle: UIColor { color(in: CATALOG, "ResultSubtitle") ?? .secondaryLabel }

    // Görseller / ikonlar
    static var posterPlaceholderBackground: UIColor { color(in: CATALOG, "PosterPlaceholderBackground") ?? .secondarySystemBackground }
    static var recentIconTint: UIColor { color(in: CATALOG, "RecentIconTint") ?? .tertiaryLabel }

    // Aksiyon / vurgu
    static var accent: UIColor { color(in: CATALOG, "Accent") ?? .systemBlue }
    static var destructive: UIColor { color(in: CATALOG, "Destructive") ?? .systemRed }

    // Boş / hata durumları
    static var emptyText: UIColor { color(in: CATALOG, "EmptyText") ?? .secondaryLabel }
}
