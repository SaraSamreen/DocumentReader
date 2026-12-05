//
//  LanguageSelectionView.swift
//  DocumentReader
//
//  Created by Mac on 09/07/2026.
//

import SwiftUI

struct LanguageSelectionView: View {
    @StateObject private var viewModel = LanguageSelectionViewModel()
    var onComplete: (String) -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            
            // Header
            VStack(alignment: .leading, spacing: 12) {
                Image("LanguageGlobeIcon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 52, height: 52)
                
                Text("Choose Your Language")
                    .font(.poppins(size: 24, weight: .extraBold))
                    .foregroundColor(.white)
                
                Text("Select your preferred language to continue.")
                    .font(.poppins(size: 14, weight: .regular))
                    .foregroundColor(.white.opacity(0.85))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(22)
            .background(GradientHeaderBackground())
            .ignoresSafeArea(edges: .top)
            
            
            // Language list
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(viewModel.languages) { language in
                        LanguageRowView(
                            language: language,
                            isSelected: language.id == viewModel.selectedLanguage.id
                        )
                        .onTapGesture {
                            viewModel.selectLanguage(language)
                        }
                        .accessibilityAddTraits(.isButton)
                    }
                }
                .padding(16)
            }
            .background(Color(hex: "4F46E5").opacity(0.08))
            
            
            // Selected confirmation + Continue button
            VStack(spacing: 12) {
                HStack(spacing: 6) {
                    Text("\(viewModel.selectedLanguage.englishName) selected")
                        .font(.poppins(size: 12, weight: .semibold))
                        .foregroundColor(Color(hex: "4F46E5"))
                    Image(systemName: "checkmark")
                        .font(.poppins(size: 12, weight: .semibold))
                        .foregroundColor(Color(hex: "4F46E5"))
                }
                .padding(.top, 8)
                
                Button(action: {
                    viewModel.confirmSelection(onComplete: onComplete)
                }) {
                    HStack {
                        Text("Continue")
                        Image(systemName: "arrow.right")
                    }
                    .font(.poppins(size: 15, weight: .bold))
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
            }
            .padding(.bottom, 25)
        }
        .background(Color(hex: "4F46E5").opacity(0.08))
    }
}

#Preview {
    LanguageSelectionView(onComplete: { _ in })
}
