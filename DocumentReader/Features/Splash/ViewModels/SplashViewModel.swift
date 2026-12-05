//
//  SplashViewModel.swift
//  DocumentReader
//
//  Created by Mac on 09/07/2026.
//

import Foundation
import Combine
import SwiftUI

class SplashViewModel: ObservableObject {
    @Published var isActive = false
    @Published var progress: CGFloat = 0
    
    func startTimer(onComplete: @escaping () -> Void) {
        withAnimation(.linear(duration: 2)) {
            progress = 1.0
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            self.isActive = true
            onComplete()
        }
    }
}
