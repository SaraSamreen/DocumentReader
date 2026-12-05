//
//  DocumentPreviewViewModel.swift
//  DocumentReader
//
//  Created by Mac on 16/07/2026.
//

import Foundation
import Combine

final class DocumentPreviewViewModel: ObservableObject {
    let file: DocumentFile
    @Published var isFavorite: Bool
    @Published var currentPage: Int = 1
    @Published var totalPages: Int = 1
    @Published var content: String

    init(file: DocumentFile, content: String) {
        self.file = file
        self.isFavorite = file.isFavorite
        self.content = content
    }
    
    func updatePageCount(_ count: Int) {
        totalPages = max(count, 1)
    }

    func loadContentIfNeeded() {
        guard file.type == .txt else { return }
        Task {
            if let loaded = try? String(contentsOf: file.url, encoding: .utf8) {
                await MainActor.run { self.content = loaded }
            }
        }
    }

    var fileTypeLabel: String {
        "\(file.type.rawValue.uppercased()) · \(file.sizeInKB.formatted(.number.precision(.fractionLength(1)))) KB"
    }

    func goToPreviousPage() {
        guard currentPage > 1 else { return }
        currentPage -= 1
    }

    func goToNextPage() {
        guard currentPage < totalPages else { return }
        currentPage += 1
    }
}
