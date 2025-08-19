//
//  MovieListPalette.swift
//  CineScope
//
//  Created by Agah Ozdemir on 14.08.2025.
//

import UIKit

enum MovieListPalette {
    private static let CATALOG = "MovieListColors" 

    // Ekran / liste zemini
    static var screenBackground: UIColor { color(in: CATALOG, "ScreenBackground") ?? .systemBackground }
    static var collectionBackground: UIColor { color(in: CATALOG, "CollectionBackground") ?? .systemBackground }
    static var separator: UIColor { color(in: CATALOG, "Separator") ?? .separator }

    // Kart / poster üzerine overlay & gradyan
    static var overlayGradientTop: UIColor { color(in: CATALOG, "OverlayGradientTop_none") ?? UIColor.black.withAlphaComponent(0.00) }
    static var overlayGradientMid: UIColor { color(in: CATALOG, "OverlayGradientMid_none") ?? UIColor.black.withAlphaComponent(0.30) }
    static var overlayGradientBottom: UIColor { color(in: CATALOG, "OverlayGradientBottom_none") ?? UIColor.black.withAlphaComponent(0.85) }

    static var bottomGradientTop: UIColor { color(in: CATALOG, "BottomGradientTop_none") ?? UIColor.clear }
    static var bottomGradientMid: UIColor { color(in: CATALOG, "BottomGradientMid_none") ?? UIColor.black.withAlphaComponent(0.85) }
    static var bottomGradientBottom: UIColor { color(in: CATALOG, "BottomGradientBottom_none") ?? UIColor.black }

    
    // Metinler
    static var title: UIColor { color(in: CATALOG, "Title") ?? .white }
    static var voteText: UIColor { color(in: CATALOG, "VoteText") ?? .white }
    static var voteCountText: UIColor { color(in: CATALOG, "VoteCountText") ?? .lightGray }

    // Favori butonu / ikon
    static var favoriteIconFilled: UIColor { color(in: CATALOG, "FavoriteIconFilled") ?? .systemPink }
    static var favoriteIconOutline: UIColor { color(in: CATALOG, "FavoriteIconOutline") ?? .white }
    static var favoriteButtonBackground: UIColor { color(in: CATALOG, "FavoriteButtonBackground") ?? UIColor.black.withAlphaComponent(0.4) }
    static var favoriteGlow: UIColor { color(in: CATALOG, "FavoriteGlow") ?? .systemPink }

    // Mod kontrol (Focused / Flow) segmenti
    static var modeSelectedBackground: UIColor { color(in: CATALOG, "ModeSelectedBackground") ?? .systemBlue }
    static var modeSelectedText: UIColor { color(in: CATALOG, "ModeSelectedText") ?? .white }
    static var modeNormalBackground: UIColor { color(in: CATALOG, "ModeNormalBackground") ?? .clear }
    static var modeNormalText: UIColor { color(in: CATALOG, "ModeNormalText") ?? .label }
    static var modeShadow: UIColor { color(in: CATALOG, "ModeShadow") ?? .systemBlue }

    // Boş durum
    static var emptyText: UIColor { color(in: CATALOG, "EmptyText") ?? .secondaryLabel }
}
