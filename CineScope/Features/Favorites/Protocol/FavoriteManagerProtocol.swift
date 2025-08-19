//
//  FavoriteManagerProtocol.swift
//  CineScope
//
//  Created by Agah Ozdemir on 6.08.2025.
//

import Foundation

protocol FavoriteManagerProtocol {
    func isFavorite(_ id: Int) -> Bool
    func addFavorite(movie: Movie)
    func removeFavorite(id: Int)
    func getAllFavoriteItems() -> [FavoriteItem]

    @discardableResult
    func removeAllFavorites() -> Int
}
