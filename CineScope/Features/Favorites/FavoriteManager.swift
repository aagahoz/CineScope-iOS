//
//  FavoriteManager.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import Foundation
import CoreData
import UIKit

final class FavoriteManager: FavoriteManagerProtocol {

    static let shared = FavoriteManager()
    private let context: NSManagedObjectContext

    private init() {
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else {
            fatalError("❌ Could not get CoreData context from AppDelegate")
        }
        self.context = appDelegate.persistentContainer.viewContext
    }

    // MARK: - Add
    func addFavorite(movie: Movie) {
        guard !isFavorite(movie.id) else { return }

        let favorite = FavoriteMovie(context: context)
        favorite.id = Int64(movie.id)
        favorite.title = movie.title
        favorite.overview = movie.overview
        favorite.popularity = movie.popularity
        favorite.posterPath = movie.posterPath
        favorite.releaseDate = movie.releaseDate
        favorite.voteAverage = movie.voteAverage
        favorite.voteCount = Int64(movie.voteCount)
        favorite.dateAdded = Date()
        saveContext()

        post(.favoriteToggled, userInfo: ["id": movie.id, "isFavorite": true])
    }

    // MARK: - Remove (single)
    func removeFavorite(id: Int) {
        let fetchRequest: NSFetchRequest<FavoriteMovie> = FavoriteMovie.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %d", id)

        if let result = try? context.fetch(fetchRequest).first {
            context.delete(result)
            saveContext()
            post(.favoriteToggled, userInfo: ["id": id, "isFavorite": false])
        }
    }

    // MARK: - Remove All
    @discardableResult
    func removeAllFavorites() -> Int {
        let fetch: NSFetchRequest<NSFetchRequestResult> = FavoriteMovie.fetchRequest()
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetch)
        deleteRequest.resultType = .resultTypeObjectIDs

        do {
            let result = try context.execute(deleteRequest) as? NSBatchDeleteResult
            let deletedIDs = (result?.result as? [NSManagedObjectID]) ?? []

            if !deletedIDs.isEmpty {
                let changes: [AnyHashable: Any] = [NSDeletedObjectsKey: deletedIDs]
                NSManagedObjectContext.mergeChanges(fromRemoteContextSave: changes, into: [context])
            }

            post(.favoritesDidChange)
            return deletedIDs.count
        } catch {
            print("❌ Failed to batch delete favorites: \(error.localizedDescription)")
            return 0
        }
    }

    // MARK: - Check
    func isFavorite(_ id: Int) -> Bool {
        let fetchRequest: NSFetchRequest<FavoriteMovie> = FavoriteMovie.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %d", id)
        return (try? context.count(for: fetchRequest)) ?? 0 > 0
    }

    // MARK: - Save
    private func saveContext() {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("❌ Failed to save context: \(error.localizedDescription)")
            }
        }
    }
    
    private func post(_ name: Notification.Name, userInfo: [AnyHashable: Any]? = nil) {
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: name, object: nil, userInfo: userInfo)
        }
    }
}


struct FavoriteItem {
    let movie: Movie
    let dateAdded: Date?
}

extension FavoriteManager {
    func getAllFavoriteItems() -> [FavoriteItem] {
        let fetchRequest: NSFetchRequest<FavoriteMovie> = FavoriteMovie.fetchRequest()
        guard let results = try? context.fetch(fetchRequest) else { return [] }

        return results.map { obj in
            let mv = Movie(
                id: Int(obj.id),
                title: obj.title ?? "",
                originalTitle: obj.title ?? "",
                overview: obj.overview ?? "",
                releaseDate: obj.releaseDate ?? "",
                posterPath: obj.posterPath,
                backdropPath: obj.backdropPath,
                voteAverage: obj.voteAverage,
                voteCount: Int(obj.voteCount),
                popularity: obj.popularity,
                genreIds: [],
                adult: false,
                originalLanguage: "",
                video: false
            )
            return FavoriteItem(movie: mv, dateAdded: obj.dateAdded)
        }
    }
}
