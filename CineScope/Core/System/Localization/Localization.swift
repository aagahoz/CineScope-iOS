//
//  Localization.swift
//  CineScopeApp
//
//  Created by Agah Ozdemir on 7.08.2025.
//

import Foundation

enum L {
    
    // MARK: - General
    enum General {

    }
    
    // MARK: - Home
    enum Home {
        static var title: String   { String(localized: "home_title") }
        static var welcome: String { String(localized: "home_welcome") }
    }

    // MARK: - Movie List
    enum MovieList {
        static var title: String { String(localized: "movie_list_title") }
        static var focused: String { String(localized: "movie_list_mode_focused") }
        static var flow: String { String(localized: "movie_list_mode_flow") }
    }
    
    // MARK: - Movie Detail
    enum MovieDetail {
        static var title: String { String(localized: "movie_detail_title") }
        static var productionCompaniesTitle: String { String(localized: "movie_production_companies_title") }
        static var recommendedMoviesTitle: String { String(localized: "movie_recommended_movies_title") }
        
        // Toast & Loading Messages
        static var pleaseWaitLoading: String { String(localized: "movie_detail_please_wait_loading") }
        static var removedFromFavorites: String { String(localized: "movie_detail_removed_from_favorites") }
        static var addedToFavorites: String { String(localized: "movie_detail_added_to_favorites") }

        // Watch Trailer
        static var watchTrailerTitle: String { String(localized: "movie_detail_watch_trailer_title") }
        static var watchTrailerSubtitle: String { String(localized: "movie_detail_watch_trailer_subtitle") }
        static var watchTrailerAXLabel: String { String(localized: "movie_detail_watch_trailer_ax_label") }
        static var watchTrailerAXHint: String { String(localized: "movie_detail_watch_trailer_ax_hint") }

        // Meta
        static var budget: String   { String(localized: "movie_meta_budget") }
        static var revenue: String  { String(localized: "movie_meta_revenue") }
        static var language: String { String(localized: "movie_meta_language") }
        static var country: String  { String(localized: "movie_meta_country") }

        // Links
        static var linksTitle: String { String(localized: "movie_links_title") }
        static var linkOfficialChip: String { String(localized: "movie_links_official_chip") }
        static var linkImdbChip: String { String(localized: "movie_links_imdb_chip") }
        static var menuCopyOfficial: String { String(localized: "movie_links_menu_copy_official") }
        static var menuCopyIMDb: String { String(localized: "movie_links_menu_copy_imdb") }

        // Backdrop
        static var votes: String { String(localized: "movie_detail_votes") }
        static var runtimeHours: String { String(localized: "movie_detail_runtime_hours") }
        static var runtimeMinutes: String { String(localized: "movie_detail_runtime_minutes") }

        // Cast
        static var castTitle: String { String(localized: "movie_cast_title") }
        static var castEmpty: String { String(localized: "movie_cast_empty") }
        static var castErrorGeneric: String { String(localized: "movie_cast_error_generic") }
    }
    
    // MARK: - PersonDetail
    enum PersonDetail {
        static var title: String { String(localized: "person_detail_title") }
        static var empty: String { String(localized: "person_detail_empty") }
        static var errorGeneric: String { String(localized: "person_detail_error_generic") }

        // Hero
        static var born: String { String(localized: "person_hero_born") }
        static var age: String { String(localized: "person_hero_age") }
        static var died: String { String(localized: "person_hero_died") }
        static var placeOfBirth: String { String(localized: "person_hero_place_of_birth") }
        static func aged(_ years: Int) -> String {
            String(localized: "person_hero_aged_format", defaultValue: "aged \(years)")
        }

        // Bio
        static var bioTitle: String { String(localized: "person_bio_title") }

        // Links
        static var linksTitle: String { String(localized: "person_links_title") }
        static var linkOfficialChip: String { String(localized: "person_links_official_chip") }
        static var linkImdbChip: String { String(localized: "person_links_imdb_chip") }
        static var menuCopyOfficial: String { String(localized: "person_links_menu_copy_official") }
        static var menuCopyIMDb: String { String(localized: "person_links_menu_copy_imdb") }

        // Gallery
        static var galleryTitle: String { String(localized: "person_gallery_title") }
        static func imagesCount(_ count: Int) -> String {
            String(localized: "person_gallery_images_count_format", defaultValue: "\(count) images")
        }
    }
    
    
    // MARK: - Search
    enum Search {
        static var title: String { String(localized: "search_title") }
        static var scopeMovies: String { String(localized: "search_scope_movies") }
        static var scopePeople: String { String(localized: "search_scope_people") }
        static var placeholder: String { String(localized: "search_placeholder") }
        static var emptyInitial: String { String(localized: "search_empty_initial") }
        static var emptyNoResults: String { String(localized: "search_empty_no_results") }
        static var errorGeneric: String { String(localized: "search_error_generic") }
        static var recentSubtitle: String { String(localized: "search_recent_subtitle") }
        static var delete: String   { String(localized: "general_delete") }
        static var retry: String   { String(localized: "general_retry") }
        
        static var clearAll: String   { String(localized: "general_retry") }
        static var emptyTitle: String   { String(localized: "general_retry") }
        static var errorTitle: String   { String(localized: "general_retry") }
        static var errorDescription: String   { String(localized: "general_retry") }

    }

    // MARK: - Favorites
    enum Favorites {
        static var title: String { String(localized: "favorites_title") }
        static var empty: String { String(localized: "favorites_empty") }
        static var errorGeneric: String { String(localized: "favorites_error_generic") }

        // Toolbar/Menu
        static var sortMenuTitle: String { String(localized: "favorites_sort_menu_title", defaultValue: "Sort") }
        static var sortByTitle: String { String(localized: "favorites_sort_by_title", defaultValue: "Title") }
        static var sortByRating: String { String(localized: "favorites_sort_by_rating", defaultValue: "Rating") }
        static var sortByPopularity: String { String(localized: "favorites_sort_by_popularity", defaultValue: "Popularity") }
        static var sortByRecent: String { String(localized: "favorites_sort_by_recent", defaultValue: "Recent") }
        static var sortByOldest: String { String(localized: "favorites_sort_by_oldest", defaultValue: "Oldest") }

        static var clearAll: String { String(localized: "favorites_clear_all", defaultValue: "Clear All") }
        static var clearAllConfirmTitle: String { String(localized: "favorites_clear_all_confirm_title", defaultValue: "Remove all favorites?") }
        static func clearAllConfirmMessage(_ count: Int) -> String {
          String(localized: "favorites_clear_all_confirm_message", defaultValue: "This will remove \(count) items from Favorites.")
        }
        static var confirm: String { String(localized: "common_confirm", defaultValue: "Confirm") }
        static var cancel: String { String(localized: "common_cancel", defaultValue: "Cancel") }
      }

    // MARK: - Settings
    enum Settings {
        static var title: String { String(localized: "settings_title") }

        // Theme Section
        static var themeSectionTitle: String { String(localized: "settings_theme_section_title") }
        static var themeOptionSystem: String { String(localized: "theme_option_system") }
        static var themeOptionLight: String { String(localized: "theme_option_light") }
        static var themeOptionDark: String { String(localized: "theme_option_dark") }

        // Language Section
        static var languageSectionTitle: String { String(localized: "settings_language_section_title") }
        static var languageOptionEnglish: String { String(localized: "language_option_english") }
        static var languageOptionTurkish: String { String(localized: "language_option_turkish") }
    }
    
    // MARK: - Errors
    enum Error {
        
    }
}
