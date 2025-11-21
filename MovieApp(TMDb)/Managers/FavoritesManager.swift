//
//  FavoritesManager.swift
//  MovieApp(TMDb)
//
//  Created by Harsh Verma on 21/11/25.
//


import Foundation

final class FavoritesManager {
    static let shared = FavoritesManager()
    private init() { load() }

    private let key = "favouriteKey"
    private var ids = Set<Int>()

    func isFavorite(id: Int) -> Bool { ids.contains(id) }

    func toggleFavorite(id: Int) {
        if ids.contains(id) { ids.remove(id) } else { ids.insert(id) }
        save()
        NotificationCenter.default.post(name: .favoritesUpdated, object: nil)
    }

    func allFavorites() -> [Int] { Array(ids) }

    private func load() {
        if let arr = UserDefaults.standard.array(forKey: key) as? [Int] {
            ids = Set(arr)
        }
    }

    private func save() {
        UserDefaults.standard.set(Array(ids), forKey: key)
    }
}

extension Notification.Name {
    static let favoritesUpdated = Notification.Name("favoritesUpdated")
}
