//
//  RecentSearchManager.swift
//  CineScope
//
//  Created by Agah Ozdemir on 14.08.2025.
//

import CoreData
import UIKit

final class RecentSearchManager {
    static let shared = RecentSearchManager()
    private let context: NSManagedObjectContext

    private init() {
        guard let app = UIApplication.shared.delegate as? AppDelegate else {
            fatalError("❌ Could not get CoreData context")
        }
        context = app.persistentContainer.viewContext
    }

    func fetch(limit: Int = 10) -> [RecentSearch] {
        let req: NSFetchRequest<RecentSearch> = RecentSearch.fetchRequest()
        req.sortDescriptors = [NSSortDescriptor(key: #keyPath(RecentSearch.createdAt), ascending: false)]
        req.fetchLimit = limit
        return (try? context.fetch(req)) ?? []
    }

    func upsert(term raw: String, maxCount: Int = 10) {
        let term = normalize(raw)
        guard !term.isEmpty else { return }

        let req: NSFetchRequest<RecentSearch> = RecentSearch.fetchRequest()
        req.predicate = NSPredicate(format: "term =[c] %@", term)
        req.fetchLimit = 1

        let now = Date()

        if let item = (try? context.fetch(req))?.first {
            item.createdAt = now
        } else {
            let item = RecentSearch(context: context)
            item.term = term
            item.createdAt = now
        }

        trimIfNeeded(maxCount: maxCount)
        save()
    }

    func remove(term raw: String) {
        let term = normalize(raw)
        let req: NSFetchRequest<RecentSearch> = RecentSearch.fetchRequest()
        req.predicate = NSPredicate(format: "term =[c] %@", term)

        if let obj = (try? context.fetch(req))?.first {
            context.delete(obj)
            save()
        }
    }

    func removeAll() {
        let req: NSFetchRequest<NSFetchRequestResult> = RecentSearch.fetchRequest()
        let delete = NSBatchDeleteRequest(fetchRequest: req)
        _ = try? context.execute(delete)
        save()
    }

    // MARK: - Helpers
    private func trimIfNeeded(maxCount: Int) {
        let all = fetch(limit: .max) // tümünü al
        guard all.count > maxCount else { return }
        // index >= maxCount olanları sil (en eski)
        for i in maxCount..<all.count {
            context.delete(all[i])
        }
    }

    private func save() {
        guard context.hasChanges else { return }
        do { try context.save() } catch {
            print("❌ RecentSearch save error: \(error)")
        }
    }

    private func normalize(_ s: String) -> String {
        s.trimmingCharacters(in: .whitespacesAndNewlines)
         .replacingOccurrences(of: "\\s+", with: " ", options: .regularExpression)
    }
}
