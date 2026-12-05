//
//  OnboardingPage.swift
//  DocumentReader
//
//  Created by Mac on 09/07/2026.
//

import Foundation

struct OnboardingPage: Identifiable {
    let id = UUID()
    let imageName: String
    let title: String
    let description: String
}

extension OnboardingPage {
    static let allPages: [OnboardingPage] = [
        OnboardingPage(
            imageName: "OnboardingAllDocuments",
            title: "All Documents in One Place",
            description: "Manage PDF, Word, Excel, PPT, and Text files easily with our all-in-one reader."
        ),
        OnboardingPage(
            imageName: "OnboardingFastSecure",
            title: "Fast & Secure Viewing",
            description: "Open and read your files instantly with a smooth and responsive interface."
        ),
        OnboardingPage(
            imageName: "OnboardingOrganizeSearch",
            title: "Organize & Search",
            description: "Easily find your files using categories and a powerful search feature."
        ),
        OnboardingPage(
            imageName: "OnboardingPremium",
            title: "Go Premium!",
            description: "Experience all features without any interruptions and enhance your productivity."
        )
    ]
}
