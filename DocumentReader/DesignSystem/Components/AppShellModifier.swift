//
//  AppShellModifier.swift
//  DocumentReader
//
//  Created by Mac on 21/07/2026.
//

import SwiftUI

/// Provides the language-selection cover and document-preview cover shared
struct AppShellModifier: ViewModifier {
    @Binding var showLanguageSelection: Bool
    @Binding var selectedFileForPreview: DocumentFile?
    let selectedLanguageCode: String
    let onFavoriteTap: (DocumentFile) -> Void
    
    func body(content: Content) -> some View {
        content
            .fullScreenCover(isPresented: $showLanguageSelection) {
                LanguageSelectionView(onComplete: { _ in
                    showLanguageSelection = false
                })
                .environment(\.locale, Locale(identifier: selectedLanguageCode))
                .environment(\.layoutDirection, Locale.layoutDirection(for: selectedLanguageCode))
            }
            .fullScreenCover(item: $selectedFileForPreview) { file in
                DocumentPreviewView(file: file, content: "", onFavoriteTap: {
                    onFavoriteTap(file)
                })
                .environment(\.locale, Locale(identifier: selectedLanguageCode))
                .environment(\.layoutDirection, Locale.layoutDirection(for: selectedLanguageCode))
            }
    }
}

extension View {
    func appShell(
        showLanguageSelection: Binding<Bool>,
        selectedFileForPreview: Binding<DocumentFile?>,
        selectedLanguageCode: String,
        onFavoriteTap: @escaping (DocumentFile) -> Void
    ) -> some View {
        modifier(AppShellModifier(
            showLanguageSelection: showLanguageSelection,
            selectedFileForPreview: selectedFileForPreview,
            selectedLanguageCode: selectedLanguageCode,
            onFavoriteTap: onFavoriteTap
        ))
    }
}
