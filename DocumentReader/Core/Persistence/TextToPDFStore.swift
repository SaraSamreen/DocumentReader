//
//  TextToPDFStore.swift
//  DocumentReader
//
//  Created by Mac on 17/07/2026.
//

import Foundation

/// Manages the persistence of documents created using the Text to PDF feature.
enum TextToPDFStore {
    private static let key = "textToPDFFilePaths"

    private static var taggedPaths: Set<String> {
        get { Set(UserDefaults.standard.stringArray(forKey: key) ?? []) }
        set { UserDefaults.standard.set(Array(newValue), forKey: key) }
    }

    static func isTextToPDF(_ url: URL) -> Bool {
        taggedPaths.contains(url.path)
    }

    static func markAsTextToPDF(_ url: URL) {
        var paths = taggedPaths
        paths.insert(url.path)
        taggedPaths = paths
    }

    static func count(in files: [DocumentFile]) -> Int {
        let existingPaths = Set(files.map { $0.url.path })
        return taggedPaths.intersection(existingPaths).count
    }
}
