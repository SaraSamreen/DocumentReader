//
//  MainMenuItem.swift
//  DocumentReader
//
//  Created by Mac on 16/07/2026.
//

import Foundation

enum MainMenuItemType: String, Identifiable {
    case shareApp
    case rateUs
    case moreApps
    case privacyPolicy

    var id: String { rawValue }
}

struct MainMenuItem: Identifiable {
    var id: MainMenuItemType { type }
    let type: MainMenuItemType
    let icon: String
    let title: String
    let tintColor: String
}
