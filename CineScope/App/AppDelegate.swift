//
//  AppDelegate.swift
//  CineScope
//
//  Created by Agah Ozdemir on 30.07.2025.
//

import UIKit
import CoreData
import Kingfisher

@main
class AppDelegate: UIResponder, UIApplicationDelegate {



    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        configureImageCache()
        return true
    }

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }

    // MARK: - Core Data stack

    lazy var persistentContainer: NSPersistentContainer = {
        /*
         The persistent container for the application. This implementation
         creates and returns a container, having loaded the store for the
         application to it. This property is optional since there are legitimate
         error conditions that could cause the creation of the store to fail.
        */
        let container = NSPersistentContainer(name: "CineScope")
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                 
                /*
                 Typical reasons for an error here include:
                 * The parent directory does not exist, cannot be created, or disallows writing.
                 * The persistent store is not accessible, due to permissions or data protectionxx when the device is locked.
                 * The device is out of space.
                 * The store could not be migrated to the current model version.
                 Check the error message to determine what the actual problem was.
                 */
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        return container
    }()

    // MARK: - Core Data Saving support

    func saveContext () {
        let context = persistentContainer.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                let nserror = error as NSError
                fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
            }
        }
    }

}

func configureImageCache() {
    let cache = ImageCache.default
    cache.memoryStorage.config.totalCostLimit = 40 * 1024 * 1024
    cache.memoryStorage.config.countLimit      = 120
    cache.memoryStorage.config.expiration      = .seconds(90)

    cache.diskStorage.config.sizeLimit   = 300 * 1024 * 1024
    cache.diskStorage.config.expiration  = .days(7)

    let downloader = ImageDownloader.default
    let sessionCfg = downloader.sessionConfiguration
    sessionCfg.waitsForConnectivity        = true
    sessionCfg.httpMaximumConnectionsPerHost = 4
    sessionCfg.timeoutIntervalForRequest   = 15
    sessionCfg.timeoutIntervalForResource  = 30

    downloader.sessionConfiguration = sessionCfg
    downloader.downloadTimeout = 15

    KingfisherManager.shared.defaultOptions = [
        .scaleFactor(UIScreen.main.scale),
        .keepCurrentImageWhileLoading,
        .cacheOriginalImage,
        .memoryCacheExpiration(.seconds(90)),
        .diskCacheExpiration(.days(7))
    ]

    NotificationCenter.default.addObserver(
        forName: UIApplication.didReceiveMemoryWarningNotification,
        object: nil, queue: .main
    ) { _ in
        ImageCache.default.clearMemoryCache()
    }

    NotificationCenter.default.addObserver(
        forName: UIApplication.didEnterBackgroundNotification,
        object: nil, queue: .main
    ) { _ in
        ImageCache.default.backgroundCleanExpiredDiskCache()
        ImageCache.default.clearMemoryCache()
    }
}
