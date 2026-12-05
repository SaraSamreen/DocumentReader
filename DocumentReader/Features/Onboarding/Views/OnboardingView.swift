//
//  OnboardingView.swift
//  DocumentReader
//
//  Created by Mac on 09/07/2026.
//  Container for the onboarding flow. Wraps all 4 OnboardingPageView


import SwiftUI

struct OnboardingView: View {
    @StateObject private var viewModel = OnboardingViewModel()
    var onComplete: () -> Void
    
    var body: some View {
        VStack {
            
            // Skip button
            HStack {
                Spacer()
                if !viewModel.isLastPage {
                    Button("Skip") {
                        viewModel.skipOnboarding(onComplete: onComplete)
                    }
                    .font(.poppins(size: 14, weight: .semibold))
                    .foregroundColor(Color(hex: "9CA3AF"))
                    .padding(.trailing, 36)
                }
            }
            
            // Swipeable pages
            TabView(selection: $viewModel.currentPage) {
                ForEach(Array(OnboardingPage.allPages.enumerated()), id: \.element.id) { index, page in
                    OnboardingPageView(page: page)
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            
            // Custom dots
            HStack(spacing: 8) {
                ForEach(0..<OnboardingPage.allPages.count, id: \.self) { index in
                    RoundedRectangle(cornerRadius: 4)
                        .fill(index == viewModel.currentPage ? Color(hex: "4F46E5") : Color(hex: "D1D5DB"))
                        .frame(width: index == viewModel.currentPage ? 24 : 8, height: 8)
                }
            }
            .padding(.bottom, 20)
            
            // Next Button
            Button(action: {
                viewModel.goToNextPage(onComplete: onComplete)
            }) {
                HStack {
                    Text(viewModel.isLastPage ? LocalizedStringKey("Get Started") : LocalizedStringKey("Next"))
                    Image(systemName: "arrow.right")
                }
                .font(.poppins(size: 16, weight: .bold))
                .foregroundColor(.white)
                .frame(width: 312, height: 49)
                .background(
                    LinearGradient(
                        colors: [Color(hex: "4F46E5"), Color(hex: "6D28D9"), Color(hex: "7C3AED")],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(14)
            }
            .padding(.bottom, 30)
        }
        .background(Color(hex: "4F46E5").opacity(0.08))
    }
}

#Preview {
    OnboardingView(onComplete: {})
}
