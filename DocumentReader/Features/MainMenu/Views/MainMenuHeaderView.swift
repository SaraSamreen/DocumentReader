//
//  MainMenuHeaderView.swift
//  DocumentReader
//
//  Created by Mac on 16/07/2026.
//

import SwiftUI

struct MainMenuHeaderView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image("MenuItem")
                .resizable()
                .frame(width: 58, height: 58)
                .clipShape(RoundedRectangle(cornerRadius: 14))
            
            Text("Document Reader")
                .font(.poppins(size: 20, weight: .extraBold))
                .foregroundColor(.white)
            
            Text("All your documents in one place")
                .font(.poppins(size: 12.5, weight: .regular))
                .foregroundColor(.white.opacity(0.65))
            
            HStack(spacing: 6) {
                Circle()
                    .fill(Color(hex: "4ADE80"))
                    .frame(width: 6, height: 6)

                Text("v1.0.0 · \(Text("Free"))")
                    .font(.poppins(size: 12.5, weight: .medium))
                    .foregroundColor(.white)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(Color.white.opacity(0.15))
            )
            .overlay(
                Capsule()
                    .stroke(Color.white.opacity(0.2), lineWidth: 1)
            )
        }
        .padding(20)
        .padding(.top, 40)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            GradientHeaderBackground(
                gradientColors: [Color(hex: "3730A3"), Color(hex: "4F46E5"), Color(hex: "7C3AED")],
                circles: [
                    HeaderCircle(opacity: 0.08, size: 130, offsetX: 100, offsetY: -80),
                    HeaderCircle(opacity: 0.08, size: 70, offsetX: 30, offsetY: 75),
                    HeaderCircle(opacity: 0.08, size: 90, offsetX: -60, offsetY: 120)
                ]
            )
        )
    }
}

#Preview {
    MainMenuHeaderView()
}
