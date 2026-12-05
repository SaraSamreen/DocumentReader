//
//  LanguageOption.swift
//  DocumentReader
//
//  Created by Mac on 09/07/2026.
//

import Foundation

struct LanguageOption: Identifiable {
    let id = UUID()
    let code: String
    let englishName: String
    let nativeName: String
    let flag: String
}

extension LanguageOption {
    static let allLanguages: [LanguageOption] = [
        LanguageOption(code: "en", englishName: "English", nativeName: "English", flag: "🇬🇧"),
        LanguageOption(code: "ar", englishName: "Arabic", nativeName: "العربية", flag: "🇸🇦"),
        LanguageOption(code: "ur", englishName: "Urdu", nativeName: "اردو", flag: "🇵🇰"),
        LanguageOption(code: "hi", englishName: "Hindi", nativeName: "हिन्दी", flag: "🇮🇳"),
        LanguageOption(code: "fr", englishName: "French", nativeName: "Français", flag: "🇫🇷"),
        LanguageOption(code: "es", englishName: "Spanish", nativeName: "Español", flag: "🇪🇸"),
        LanguageOption(code: "de", englishName: "German", nativeName: "Deutsch", flag: "🇩🇪"),
        LanguageOption(code: "zh-HK", englishName: "Chinese", nativeName: "中文", flag: "🇨🇳"),
        LanguageOption(code: "tr", englishName: "Turkish", nativeName: "Türkçe", flag: "🇹🇷"),
        LanguageOption(code: "pt-PT", englishName: "Portuguese", nativeName: "Português", flag: "🇵🇹")
    ]
}
