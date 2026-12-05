//
//  LanguagePreference.swift
//  DocumentReader
//
//  Created by Mac on 16/07/2026.
//

import Foundation

/// Manages the user's selected language preference.
enum LanguagePreference {
       static let key = "selectedLanguageCode"
    
    static var current: String {
        get { UserDefaults.standard.string(forKey: key) ?? "en" }
        set { UserDefaults.standard.set(newValue, forKey: key) }
    }
}
