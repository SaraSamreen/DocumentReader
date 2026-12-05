//
//  SeeAllFilesView.swift
//  DocumentReader
//
//  Created by Mac on 10/07/2026.
//

import SwiftUI
import UniformTypeIdentifiers

struct SeeAllFilesView: View {
    @StateObject private var viewModel: SeeAllFilesViewModel
    @State private var selectedFileForPreview: DocumentFile?
    @AppStorage(LanguagePreference.key) private var selectedLanguageCode: String = "en"
    @Environment(\.dismiss) private var dismiss

    // Creates the view model using the existing HomeViewModel. This keeps SeeAllFilesView synced with HomeView.
    init(initialCategory: FileType, homeViewModel: HomeViewModel) {
        _viewModel = StateObject(
            wrappedValue: SeeAllFilesViewModel(initialCategory: initialCategory
                                               , homeViewModel: homeViewModel
                                              )
        )
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.primary)
                }
                .accessibilityLabel("Back")

                Text("All Files")
                    .font(.system(size: 20, weight: .semibold))

                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)

            ScrollView(.horizontal, showsIndicators: false) {
                ScrollViewReader { proxy in
                    HStack(spacing: 10) {
                        ForEach(viewModel.pillCategories) { category in
                            CategoryPillView(
                                category: category,
                                isSelected: viewModel.selectedCategory == category.type
                            )
                            .id(category.type)
                            .onTapGesture {
                                viewModel.selectCategory(category.type)
                            }
                            .accessibilityAddTraits(.isButton)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .onAppear {
                        proxy.scrollTo(viewModel.selectedCategory, anchor: .center)
                    }
                }
            }

            if viewModel.filteredFiles.isEmpty {
                Spacer()
                EmptyStateView(
                    title: "No documents found",
                    subtitle: viewModel.searchText.isEmpty
                    ? "Tap the folder icon above to pick a folder"
                    : "No results for \"\(viewModel.searchText)\""
                )
                Spacer()
            } else {
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(viewModel.filteredFiles) { file in
                            FileRowView(file: file, onFavoriteTap: {
                                viewModel.toggleFavorite(file)
                            }, onRowTap: {
                                selectedFileForPreview = file
                            },
                                        onDelete: {
                                                viewModel.deleteFile(file)
                                            })
                        }
                    }
                    .padding(16)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(hex: "4F46E5").opacity(0.08))
        .navigationBarBackButtonHidden(true)
        .appShell(
            showLanguageSelection: .constant(false),
            selectedFileForPreview: $selectedFileForPreview,
            selectedLanguageCode: selectedLanguageCode,
            onFavoriteTap: { file in viewModel.toggleFavorite(file) }
        )
    }
}

#Preview {
    SeeAllFilesView(initialCategory: .all, homeViewModel: HomeViewModel())
}
