//
//  DocumentFile.swift
//  DocumentReader
//
//  Created by Mac on 10/07/2026.

import Foundation

struct DocumentFile: Identifiable {
    var id: String { url.path }
    let name: String
    let sizeInKB: Double
    let dateAdded: Date
    let type: FileType
    var isFavorite: Bool
    let url: URL
}

extension Array where Element == DocumentFile {
    /// Shared by HomeViewModel and SeeAllFilesViewModel so their filtering rules can't drift apart.
    func filtered(by category: FileType, searchText: String) -> [DocumentFile] {
        var result: [DocumentFile]

        switch category {
        case .all:
            result = self
        case .favorites:
            result = filter { $0.isFavorite }
        case .camScanner:
            result = filter { ScanStore.isScanned($0.url) }
        case .textToPDF:
            result = filter { TextToPDFStore.isTextToPDF($0.url) }
        default:
            result = filter { $0.type == category }
        }

        if !searchText.isEmpty {
            result = result.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }

        return result
    }
}
