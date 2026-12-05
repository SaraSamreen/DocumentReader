//
//  OnboardingViewModel.swift
//  DocumentReader
//
//  Created by Mac on 09/07/2026.
//

import Foundation
import Combine

class OnboardingViewModel: ObservableObject {
    @Published var currentPage = 0
    
    private let pages = OnboardingPage.allPages
    
    var isLastPage: Bool {
        currentPage == pages.count - 1
    }
    
    func goToNextPage(onComplete: @escaping () -> Void) {
        if isLastPage {
            OnboardingStatus.hasCompleted = true
            onComplete()
        } else {
            currentPage += 1
        }
    }

    func skipOnboarding(onComplete: @escaping () -> Void) {
        OnboardingStatus.hasCompleted = true
        onComplete()
    }
}

