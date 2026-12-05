//
//  LanguageSelectionViewModel.swift
//  DocumentReader
//
//  Created by Mac on 09/07/2026.
//

import Foundation
import Combine

class LanguageSelectionViewModel: ObservableObject {
    @Published var selectedLanguage: LanguageOption
    
    let languages = LanguageOption.allLanguages
    
    init() {
        let savedCode = LanguagePreference.current
        self.selectedLanguage = LanguageOption.allLanguages.first(where: { $0.code == savedCode })
            ?? LanguageOption.allLanguages.first(where: { $0.code == "en" })
            ?? LanguageOption.allLanguages[0]
    }
    
    func selectLanguage(_ language: LanguageOption) {
        selectedLanguage = language
    }
    
    func confirmSelection(onComplete: @escaping (String) -> Void) {
        LanguagePreference.current = selectedLanguage.code
        onComplete(selectedLanguage.code)
    }
}
