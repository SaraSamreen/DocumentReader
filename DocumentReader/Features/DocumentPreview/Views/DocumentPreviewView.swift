//
//  DocumentPreviewView.swift
//  DocumenReader
//
//  Created by Mac on 16/07/2026.
//

import SwiftUI

struct DocumentPreviewView: View {

    @StateObject private var viewModel: DocumentPreviewViewModel
    @Environment(\.dismiss) private var dismiss
    let onFavoriteTap: () -> Void

    init(
        file: DocumentFile,
        content: String,
        onFavoriteTap: @escaping () -> Void
    ) {
        _viewModel = StateObject(wrappedValue: DocumentPreviewViewModel(file: file, content: content))
        self.onFavoriteTap = onFavoriteTap
    }

    var body: some View {
        VStack(spacing: 0) {

            //Displays header.
            DocumentPreviewHeaderView(
                fileName: viewModel.file.name,
                fileTypeLabel: viewModel.fileTypeLabel,
                isFavorite: viewModel.isFavorite,
                onBackTap: { dismiss() },
                onFavoriteTap: {
                    viewModel.isFavorite.toggle()
                    onFavoriteTap()
                }
            )

            DocumentPreviewCardView(
                file: viewModel.file,
                content: viewModel.content,
                currentPage: viewModel.currentPage,
                onPageCountResolved: { viewModel.updatePageCount($0) }
            )
            .frame(maxHeight: .infinity)

            if viewModel.file.type == .pdf {
                DocumentPreviewPagerView(
                    currentPage: viewModel.currentPage,
                    totalPages: viewModel.totalPages,
                    onPrevious: viewModel.goToPreviousPage,
                    onNext: viewModel.goToNextPage
                )
            }
        }
        .background(Color(hex: "4F46E5").opacity(0.08))
        .ignoresSafeArea(edges: .top)
        .onAppear {
            viewModel.loadContentIfNeeded()
        }
    }
}

#Preview {
    DocumentPreviewView(
        file: DocumentFile(
            name: "Yuan Jianjun.txt",
            sizeInKB: 2.4,
            dateAdded: Date(),
            type: .txt,
            isFavorite: false,
            url: URL(fileURLWithPath: "/nonexistent/x.txt")
        ),
        content: "Yuan Jianjun\n\nPERSONAL INFORMATION\n...",
        onFavoriteTap: {}
    )
}
