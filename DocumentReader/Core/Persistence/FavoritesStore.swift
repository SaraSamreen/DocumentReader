//
//  FavoritesStore.swift
//  DocumentReader
//
//  Created by Mac on 17/07/2026.
//

import Foundation

/// Manages the persistence of users' favorite documents.
nonisolated enum FavoritesStore {
    private static let key = "favoritedFilePaths"
    
    private static var favoritedPaths: Set<String> {
        get { Set(UserDefaults.standard.stringArray(forKey: key) ?? []) }
        set { UserDefaults.standard.set(Array(newValue), forKey: key) }
    }
    
    static func isFavorite(_ url: URL) -> Bool {
        favoritedPaths.contains(url.path)
    }
    
    static func toggle(_ url: URL) {
        var paths = favoritedPaths
        if paths.contains(url.path) {
            paths.remove(url.path)
        } else {
            paths.insert(url.path)
        }
        favoritedPaths = paths
    }
}

