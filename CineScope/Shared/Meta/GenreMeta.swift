//
//  GenreMeta.swift
//  CineScope
//
//  Created by Agah Ozdemir on 7.08.2025.
//

import UIKit

struct GenreMetaInfo {
    let icon: String     // SF Symbol name
    let color: UIColor
}

enum GenreMeta {
    static func info(for genreID: Int) -> GenreMetaInfo {
        switch genreID {
        case 28:    return .init(icon: "bolt.fill",                 color: MovieDetailPalette.genreAction)
        case 12:    return .init(icon: "map.fill",                  color: MovieDetailPalette.genreAdventure)
        case 16:    return .init(icon: "sparkles",                  color: MovieDetailPalette.genreAnimation)
        case 35:    return .init(icon: "face.smiling",              color: MovieDetailPalette.genreComedy)
        case 80:    return .init(icon: "exclamationmark.shield",    color: MovieDetailPalette.genreCrime)
        case 99:    return .init(icon: "doc.text.magnifyingglass",  color: MovieDetailPalette.genreDocumentary)
        case 18:    return .init(icon: "theatermasks",              color: MovieDetailPalette.genreDrama)
        case 10751: return .init(icon: "house.fill",                color: MovieDetailPalette.genreFamily)
        case 14:    return .init(icon: "wand.and.stars",            color: MovieDetailPalette.genreFantasy)
        case 36:    return .init(icon: "book.closed.fill",          color: MovieDetailPalette.genreHistory)
        case 27:    return .init(icon: "eye.fill",                  color: MovieDetailPalette.genreHorror)
        case 10402: return .init(icon: "music.note",                color: MovieDetailPalette.genreMusic)
        case 9648:  return .init(icon: "questionmark.circle",       color: MovieDetailPalette.genreMystery)
        case 10749: return .init(icon: "heart.fill",                color: MovieDetailPalette.genreRomance)
        case 878:   return .init(icon: "atom",                      color: MovieDetailPalette.genreScienceFiction)
        case 10770: return .init(icon: "tv.fill",                   color: MovieDetailPalette.genreTVMovie)
        case 53:    return .init(icon: "burst.fill",                color: MovieDetailPalette.genreThriller)
        case 10752: return .init(icon: "shield.lefthalf.fill",      color: MovieDetailPalette.genreWar)
        case 37:    return .init(icon: "sun.dust.fill",             color: MovieDetailPalette.genreWestern)
        default:    return .init(icon: "film",                      color: MovieDetailPalette.placeholderText)
        }
    }
}
