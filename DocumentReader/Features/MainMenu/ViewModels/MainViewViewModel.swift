//
//  MainViewViewModel.swift
//  DocumentReader
//
//  Created by Mac on 16/07/2026.
//

import Foundation
import Combine
import UIKit

final class MainMenuViewModel: ObservableObject {
    
    let items: [MainMenuItem] = [
        MainMenuItem(type: .shareApp, icon: "square.and.arrow.up", title: "Share App", tintColor: "10B981"),
        MainMenuItem(type: .rateUs, icon: "star.fill", title: "Rate Us", tintColor: "F59E0B"),
        MainMenuItem(type: .moreApps, icon: "square.grid.2x2.fill", title: "More Apps", tintColor: "8B5CF6"),
        MainMenuItem(type: .privacyPolicy, icon: "checkmark.shield.fill", title: "Privacy Policy", tintColor: "10B981")
    ]
    
    func handleTap(on item: MainMenuItem) {
        switch item.type {
        case .shareApp:
            break
        case .rateUs:
            break
        case .moreApps:
            openURL(AppLinks.moreApps)
        case .privacyPolicy:
            openURL(AppLinks.privacyPolicy)
        }
    }
    
    private func openURL(_ url: URL?) {
        guard let url = url else { return }
        UIApplication.shared.open(url)
    }
}
