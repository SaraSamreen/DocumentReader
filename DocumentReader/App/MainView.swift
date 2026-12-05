//
//  MainView.swift
//  DocumentReader
//
//  Created by Mac on 08/07/2026.
//

import SwiftUI

enum AppScreen {
    case splash
    case onboarding
    case languageSelection
    case home
}

struct MainView: View {
    @State private var currentScreen: AppScreen = .splash
    @AppStorage(LanguagePreference.key)
    private var selectedLanguageCode: String = "en"
    
    var body: some View {
        Group {
            switch currentScreen {
            case .splash:
                SplashView(onComplete: {
                    currentScreen = OnboardingStatus.hasCompleted ? .home : .languageSelection
                })
            case .languageSelection:
                LanguageSelectionView(onComplete: { _ in
                    currentScreen = .onboarding
                })
            case .onboarding:
                OnboardingView(onComplete: {
                    currentScreen = .home
                })
            case .home:
                HomeView()
            }
        }
        
        .environment(\.locale, Locale(identifier: selectedLanguageCode))
        .environment(
            \.layoutDirection,
            Locale.layoutDirection(for: selectedLanguageCode)
        )
    }
}

#Preview {
    MainView()
}
