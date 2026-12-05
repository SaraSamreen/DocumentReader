//
//   OnboardingStatus.swift
//  DocumentReader
//
//  Created by Mac on 09/07/2026.
//

import Foundation

/// Persists whether the user has completed the onboarding flow.
enum OnboardingStatus {
    private static let key = "hasCompletedOnboarding"
    
    static var hasCompleted: Bool {
        get { UserDefaults.standard.bool(forKey: key) }
        set { UserDefaults.standard.set(newValue, forKey: key) }
    }
}
