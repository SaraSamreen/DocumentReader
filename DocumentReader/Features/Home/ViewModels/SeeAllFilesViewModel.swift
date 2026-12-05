//
//  SeeAllFilesViewModel.swift
//  DocumentReader
//
//  Created by Mac on 10/07/2026.
//

import Foundation
import Combine

@MainActor
class SeeAllFilesViewModel: ObservableObject {
    @Published var selectedCategory: FileType
    @Published var searchText: String = ""
    
    private let homeViewModel: HomeViewModel
    private var cancellables = Set<AnyCancellable>()
    let categories = FileTypeCategory.allCategories
    
    var pillCategories: [FileTypeCategory] {
        categories.filter { $0.type != .camScanner && $0.type != .textToPDF }
    }
    
    init(initialCategory: FileType, homeViewModel: HomeViewModel) {
        self.selectedCategory = initialCategory
        self.homeViewModel = homeViewModel
        
        // Whenever homeViewModel changes, tell SeeAllFilesView to refresh too.
        homeViewModel.objectWillChange
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.objectWillChange.send()
            }
            .store(in: &cancellables)
    }
    
    var filteredFiles: [DocumentFile] {
            homeViewModel.files.filtered(by: selectedCategory, searchText: searchText)
        }
    
    func selectCategory(_ type: FileType) {
        selectedCategory = type
    }
    
    func toggleFavorite(_ file: DocumentFile) {
        homeViewModel.toggleFavorite(file)
    }
    
    func deleteFile(_ file: DocumentFile) {
        homeViewModel.deleteFile(file)
    }
    
    func importFiles(from folderURL: URL) {
        homeViewModel.importFiles(from: folderURL)
    }
}
