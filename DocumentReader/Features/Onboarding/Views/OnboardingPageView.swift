//
//  OnboardingPageView.swift
//  DocumentReader
//
//  Created by Mac on 09/07/2026.
//
//  Reusable layout for a single onboarding page

import SwiftUI

struct OnboardingPageView: View {
    let page: OnboardingPage
    
    var body: some View {
        VStack(spacing: 0){
            Spacer()
                .frame(height: 51)
            
            Image(page.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 260, height: 308)
                .padding(.bottom, 8)
            
            Text(LocalizedStringKey(page.title))
                .font(.poppins(size: 24, weight: .extraBold))
                .foregroundColor(Color(hex: "0F0A2C"))
                .multilineTextAlignment(.center)
                .frame(width: 280)
            
            Text(LocalizedStringKey(page.description))
                .font(.poppins(size: 13.5, weight: .regular))
                .foregroundColor(Color(hex: "6B7280"))
                .multilineTextAlignment(.center)
                .frame(width: 280)
                .fixedSize(horizontal: false, vertical: true)
            
            Spacer()
        }
    }
}

#Preview {
    OnboardingPageView(page: OnboardingPage.allPages[0])
}
