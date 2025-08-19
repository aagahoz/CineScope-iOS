//
//  MovieDetailPalette.swift
//  CineScope
//
//  Created by Agah Ozdemir on 14.08.2025.
//

import UIKit

enum MovieDetailPalette {
    private static let C = "MovieDetailColors"

    // Ekran / Zemin
    static var screenBackground: UIColor { color(in: C, "ScreenBackground") ?? .systemBackground }
    static var imagePlaceholder: UIColor { color(in: C, "ImagePlaceholder") ?? .secondarySystemBackground }

    // Başlıklar
    static var title: UIColor { color(in: C, "Title") ?? .label }
    static var originalTitle: UIColor { color(in: C, "OriginalTitle") ?? .secondaryLabel }
    static var tagline: UIColor { color(in: C, "Tagline") ?? UIColor { $0.userInterfaceStyle == .dark ? .systemTeal : .systemIndigo } }

    // Bölüm başlıkları / Placeholder
    static var sectionTitle: UIColor { color(in: C, "SectionTitle") ?? .label }
    static var placeholderText: UIColor { color(in: C, "PlaceholderText") ?? .secondaryLabel }

    // Overview kartı
    static var overviewText: UIColor { color(in: C, "OverviewText") ?? .label }
    static var overviewAccent: UIColor { color(in: C, "OverviewAccent") ?? UIColor.systemTeal.withAlphaComponent(0.25) }
    static var overviewGradientBottom: UIColor { color(in: C, "OverviewGradientBottom") ?? .systemBackground }
    static var chevronTint: UIColor { color(in: C, "ChevronTint") ?? .systemGray2 }

    // Trailer
    static var trailerPlayIcon: UIColor { color(in: C, "TrailerPlayIcon") ?? .systemRed }
    static var trailerTitle: UIColor { color(in: C, "TrailerTitle") ?? .label }
    static var trailerSubtitle: UIColor { color(in: C, "TrailerSubtitle") ?? .secondaryLabel }

    // Link/Chip
    static var linkIcon: UIColor { color(in: C, "LinkIcon") ?? .systemBlue }
    static var linkTitle: UIColor { color(in: C, "LinkTitle") ?? .label }
    static var chipBackground: UIColor { color(in: C, "ChipBackground") ?? UIColor.label.withAlphaComponent(0.25) }
    static var chipText: UIColor { color(in: C, "ChipText") ?? .white }

    // Meta kartları
    static var infoCardBackground: UIColor { color(in: C, "InfoCardBackground") ?? UIColor.secondarySystemGroupedBackground.withAlphaComponent(0.6) }
    static var infoTitle: UIColor { color(in: C, "InfoTitle") ?? .secondaryLabel }
    static var infoValue: UIColor { color(in: C, "InfoValue") ?? .label }
    static var infoIcon: UIColor { color(in: C, "InfoIcon") ?? .label }

    // Hata
    static var errorText: UIColor { color(in: C, "ErrorText") ?? .systemRed }

    // Genre renkleri
    static var genreAction: UIColor { color(in: C, "GenreAction") ?? .systemRed }
    static var genreAdventure: UIColor { color(in: C, "GenreAdventure") ?? .systemOrange }
    static var genreAnimation: UIColor { color(in: C, "GenreAnimation") ?? .systemYellow }
    static var genreComedy: UIColor { color(in: C, "GenreComedy") ?? .systemTeal }
    static var genreCrime: UIColor { color(in: C, "GenreCrime") ?? .systemIndigo }
    static var genreDocumentary: UIColor { color(in: C, "GenreDocumentary") ?? .systemGray }
    static var genreDrama: UIColor { color(in: C, "GenreDrama") ?? .systemBlue }
    static var genreFamily: UIColor { color(in: C, "GenreFamily") ?? .systemPink }
    static var genreFantasy: UIColor { color(in: C, "GenreFantasy") ?? .systemPurple }
    static var genreHistory: UIColor { color(in: C, "GenreHistory") ?? .brown }
    static var genreHorror: UIColor { color(in: C, "GenreHorror") ?? .systemRed }
    static var genreMusic: UIColor { color(in: C, "GenreMusic") ?? .systemMint }
    static var genreMystery: UIColor { color(in: C, "GenreMystery") ?? .systemGray2 }
    static var genreRomance: UIColor { color(in: C, "GenreRomance") ?? .systemPink }
    static var genreScienceFiction: UIColor { color(in: C, "GenreScienceFiction") ?? .systemGreen }
    static var genreTVMovie: UIColor { color(in: C, "GenreTVMovie") ?? .darkGray }
    static var genreThriller: UIColor { color(in: C, "GenreThriller") ?? .systemOrange }
    static var genreWar: UIColor { color(in: C, "GenreWar") ?? .systemGray }
    static var genreWestern: UIColor { color(in: C, "GenreWestern") ?? .systemBrown }
}
