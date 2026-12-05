//
//  HomeViewModel.swift
//  DocumentReader
//
//  Created by Mac on 10/07/2026.
//


import Foundation
import Combine
import VisionKit
import UIKit
import CoreImage
import SwiftUI

enum ScanSource: Identifiable {
    case camScanner
    case textToPDF

    var id: Self { self }
}

enum FileOperationError: LocalizedError {
    case deleteFailed(Error)
    case saveFailed(Error)
    case noActiveFolder
    case importFailed(Error)

    var errorDescription: String? {
            switch self {
            case .deleteFailed(let underlying):
                return String(localized: "Couldn't delete the file: \(underlying.localizedDescription)")
            case .saveFailed(let underlying):
                return String(localized: "Couldn't save the scan: \(underlying.localizedDescription)")
            case .noActiveFolder:
                return String(localized: "Pick a folder before scanning so DocumentReader knows where to save your files.")
            case .importFailed(let underlying):
                return String(localized: "Couldn't import that folder: \(underlying.localizedDescription)")
            }
        }
}

@MainActor
final class HomeViewModel: ObservableObject {
    @Published var selectedCategory: FileType = .all
    @Published var searchText: String = ""
    @Published var files: [DocumentFile] = []
    @Published var fileOperationError: FileOperationError?

    let categories = FileTypeCategory.allCategories
    private(set) var importedFolderURLs: [URL] = []
    private(set) var activeFolderURL: URL?

    private let scanProcessor = PDFScanProcessor()
    private var accessingFolderURLs: Set<URL> = []
    private var isRescanning = false
    private var rescanQueuedWhileBusy = false

    private func beginAccessingIfNeeded(_ folderURL: URL) {
        guard !accessingFolderURLs.contains(folderURL) else { return }
        if folderURL.startAccessingSecurityScopedResource() {
            accessingFolderURLs.insert(folderURL)
        }
    }

    private func stopAccessingAll() {
        for url in accessingFolderURLs {
            url.stopAccessingSecurityScopedResource()
        }
        accessingFolderURLs.removeAll()
    }

    deinit {
        for url in accessingFolderURLs {
            url.stopAccessingSecurityScopedResource()
        }
    }

    var filteredFiles: [DocumentFile] {
            files.filtered(by: selectedCategory, searchText: searchText)
        }

    var sectionTitle: LocalizedStringKey {
        if !searchText.isEmpty {
            return "Search Results"
        }
        switch selectedCategory {
        case .all: return "All Files"
        case .favorites: return "Favourites"
        default: return LocalizedStringKey(categories.first(where: { $0.type == selectedCategory })?.title ?? "Files")
        }
    }

    func count(for type: FileType) -> Int {
        switch type {
        case .all:
            return files.count
        case .favorites:
            return files.filter { $0.isFavorite }.count
        case .camScanner:
            return ScanStore.count(in: files)
        case .textToPDF:
            return TextToPDFStore.count(in: files)
        default:
            return files.filter { $0.type == type }.count
        }
    }

    func selectCategory(_ type: FileType) {
        selectedCategory = type
    }

    func toggleFavorite(_ file: DocumentFile) {
        FavoritesStore.toggle(file.url)
        guard let index = files.firstIndex(where: { $0.id == file.id }) else { return }
        files[index].isFavorite.toggle()
    }
    
    //Delete File
    func deleteFile(_ file: DocumentFile) {
            do {
                try FileManager.default.removeItem(at: file.url)
                if file.isFavorite {
                    FavoritesStore.toggle(file.url)
                }
                files.removeAll { $0.id == file.id }
            } catch {
                print("Failed to delete file: \(error)")
                fileOperationError = .deleteFailed(error)
            }
        }

    // MARK: - File Import
    func loadPersistedFolderIfAvailable() {
        guard let bookmarksArray = UserDefaults.standard.array(forKey: "importedFolderBookmarks") as? [Data] else {
            return
        }

        var resolvedURLs: [URL] = []
        var refreshedBookmarks: [Data] = []
        var didRefreshAny = false

        for bookmarkData in bookmarksArray {
            var isStale = false
            guard let folderURL = try? URL(
                resolvingBookmarkData: bookmarkData,
                options: [],
                relativeTo: nil,
                bookmarkDataIsStale: &isStale
            ) else {
                continue
            }

            resolvedURLs.append(folderURL)
            beginAccessingIfNeeded(folderURL)

            if isStale {
                if let refreshed = try? folderURL.bookmarkData() {
                    refreshedBookmarks.append(refreshed)
                    didRefreshAny = true
                } else {
                    refreshedBookmarks.append(bookmarkData)
                }
            } else {
                refreshedBookmarks.append(bookmarkData)
            }
        }

        importedFolderURLs = resolvedURLs
        if didRefreshAny || refreshedBookmarks.count != bookmarksArray.count {
            UserDefaults.standard.set(refreshedBookmarks, forKey: "importedFolderBookmarks")
        }

        activeFolderURL = importedFolderURLs.last
        rescanAllFolders()
    }

    func importFiles(from folderURL: URL) {
        beginAccessingIfNeeded(folderURL)
        stopAccessingAll()
        beginAccessingIfNeeded(folderURL)

        importedFolderURLs = [folderURL]
        activeFolderURL = folderURL

        if let bookmarkData = try? folderURL.bookmarkData() {
            UserDefaults.standard.set([bookmarkData], forKey: "importedFolderBookmarks")
        }

        rescanAllFolders()
    }
    
    private func rescanAllFolders() {
        guard !isRescanning else {
            rescanQueuedWhileBusy = true
            return
        }
        isRescanning = true

        let folders = importedFolderURLs
        for folderURL in folders { beginAccessingIfNeeded(folderURL) }

        Task.detached(priority: .userInitiated) { [weak self] in
            guard let self else { return }
            var merged: [DocumentFile] = []
            for folderURL in folders {
                merged.append(contentsOf: self.scanFolder(folderURL))
            }

            let result = merged
            await MainActor.run {
                self.files = result
                self.isRescanning = false
                if self.rescanQueuedWhileBusy {
                    self.rescanQueuedWhileBusy = false
                    self.rescanAllFolders()
                }
            }
        }
    }

    nonisolated private func scanFolder(_ folderURL: URL) -> [DocumentFile] {
        var results: [DocumentFile] = []

        let fileManager = FileManager.default
        guard let enumerator = fileManager.enumerator(
            at: folderURL,
            includingPropertiesForKeys: [.fileSizeKey, .contentModificationDateKey],
            options: [.skipsHiddenFiles]
        ) else {
            return results
        }

        for case let fileURL as URL in enumerator {
            guard let fileType = fileType(for: fileURL) else { continue }

            let resourceValues = try? fileURL.resourceValues(forKeys: [.fileSizeKey, .contentModificationDateKey])
            let sizeInBytes = resourceValues?.fileSize ?? 0
            let sizeInKB = Double(sizeInBytes) / 1024.0
            let dateAdded = resourceValues?.contentModificationDate ?? Date()

            results.append(
                DocumentFile(
                    name: fileURL.lastPathComponent,
                    sizeInKB: sizeInKB,
                    dateAdded: dateAdded,
                    type: fileType,
                    isFavorite: FavoritesStore.isFavorite(fileURL),
                    url: fileURL
                )
            )
        }

        return results.sorted { $0.dateAdded > $1.dateAdded }
    }

    nonisolated private func fileType(for url: URL) -> FileType? {
        switch url.pathExtension.lowercased() {
        case "pdf": return .pdf
        case "doc", "docx": return .word
        case "xls", "xlsx": return .excel
        case "ppt", "pptx": return .ppt
        case "txt": return .txt
        default: return nil
        }
    }
    
    private func requireActiveFolder() -> URL? {
        guard let folderURL = activeFolderURL else {
            fileOperationError = .noActiveFolder
            return nil
        }
        return folderURL
    }

    // MARK: - Scan saving

    @discardableResult
    func saveScan(pages: [CapturedPage], source: ScanSource) async -> DocumentFile? {
        guard let folderURL = requireActiveFolder() else {
            return nil
        }
        guard !pages.isEmpty else { return nil }

        let images = pages.map(\.image)
        let fileName = fileName(prefix: source == .camScanner ? "Scan" : "TextToPDF")

        let pdfData = await Task.detached(priority: .userInitiated) { [scanProcessor] in
            scanProcessor.renderPDF(from: images)
        }.value

        return await persistScan(pdfData: pdfData, fileName: fileName, folderURL: folderURL, source: source)
    }

    @discardableResult
    func saveScan(image: UIImage, content: String, source: ScanSource) async -> DocumentFile? {
        guard let folderURL = requireActiveFolder() else {
            return nil
        }

        let fileName = fileName(prefix: "TextToPDF")

        let pdfData = await Task.detached(priority: .userInitiated) { [scanProcessor] in
            scanProcessor.renderPDF(from: [image])
        }.value

        return await persistScan(pdfData: pdfData, fileName: fileName, folderURL: folderURL, source: source)
    }

    @discardableResult
    func saveScan(text: String, source: ScanSource) async -> DocumentFile? {
        guard let folderURL = requireActiveFolder() else {
            return nil
        }

        let fileName = fileName(prefix: "TextToPDF")

        let pdfData = await Task.detached(priority: .userInitiated) { [scanProcessor] in
            scanProcessor.renderTextPDF(text)
        }.value

        return await persistScan(pdfData: pdfData, fileName: fileName, folderURL: folderURL, source: source)
    }

    private static let fileNameFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd_HHmmss"
        return formatter
    }()

    private func fileName(prefix: String) -> String {
        "\(prefix)_\(HomeViewModel.fileNameFormatter.string(from: Date())).pdf"
    }

    private func persistScan(pdfData: Data, fileName: String, folderURL: URL, source: ScanSource) async -> DocumentFile? {
        let destinationURL = folderURL.appendingPathComponent(fileName)

        let writeResult: Result<Int, Error> = await Task.detached(priority: .userInitiated) {
            do {
                try pdfData.write(to: destinationURL)
                let size = (try? destinationURL.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? pdfData.count
                return .success(size)
            } catch {
                return .failure(error)
            }
        }.value

        switch writeResult {
        case .failure(let error):
            print("Failed to save scan: \(error)")
            fileOperationError = .saveFailed(error)
            return nil
        case .success(let sizeInBytes):
            switch source {
            case .camScanner:
                ScanStore.markAsScanned(destinationURL)
            case .textToPDF:
                TextToPDFStore.markAsTextToPDF(destinationURL)
            }

            let newFile = DocumentFile(
                name: destinationURL.lastPathComponent,
                sizeInKB: Double(sizeInBytes) / 1024.0,
                dateAdded: Date(),
                type: .pdf,
                isFavorite: false,
                url: destinationURL
            )
            files.insert(newFile, at: 0)
            rescanAllFolders()
            return newFile
        }
    }
}
