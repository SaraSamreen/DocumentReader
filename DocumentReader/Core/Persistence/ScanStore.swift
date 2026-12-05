//
//  ScanStore.swift
//  DocumentReader
//
//  Created by Mac on 17/07/2026.
//

import Foundation

/// Manages the persistence of scanned document paths.
enum ScanStore {
    private static let key = "scannedFilePaths"

    private static var scannedPaths: Set<String> {
        get { Set(UserDefaults.standard.stringArray(forKey: key) ?? []) }
        set { UserDefaults.standard.set(Array(newValue), forKey: key) }
    }

    static func isScanned(_ url: URL) -> Bool {
        scannedPaths.contains(url.path)
    }

    static func markAsScanned(_ url: URL) {
        var paths = scannedPaths
        paths.insert(url.path)
        scannedPaths = paths
    }

    static func count(in files: [DocumentFile]) -> Int {
        let existingPaths = Set(files.map { $0.url.path })
        return scannedPaths.intersection(existingPaths).count
    }
}
