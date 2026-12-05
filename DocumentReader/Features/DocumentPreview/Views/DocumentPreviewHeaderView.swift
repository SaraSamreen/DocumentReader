//
//  DocumentPreviewHeaderView.swift
//  DocumentReader
//
//  Created by Mac on 16/07/2026.
//

import SwiftUI

struct DocumentPreviewHeaderView: View {
    let fileName: String
    let fileTypeLabel: String
    let isFavorite: Bool
    let onBackTap: () -> Void
    let onFavoriteTap: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            Button(action: onBackTap) {
                Image(systemName: "arrow.left")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.white.opacity(0.15))
                    )
            }
            .accessibilityLabel("Back")

            VStack(alignment: .leading, spacing: 2) {
                Text(fileName)
                    .font(.poppins(size: 17, weight: .bold))
                    .foregroundColor(.white)
                    .lineLimit(1)

                Text(fileTypeLabel)
                    .font(.poppins(size: 13, weight: .regular))
                    .foregroundColor(.white.opacity(0.7))
            }

            Spacer()

            Button(action: onFavoriteTap) {
                Image(systemName: isFavorite ? "star.fill" : "star")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.white.opacity(0.15))
                    )
            }
            .accessibilityLabel(isFavorite ? "Remove from Favorites" : "Add to Favorites")
        }
        .padding(.horizontal, 16)
        .padding(.top, 56)
        .padding(.bottom, 20)
        .frame(maxWidth: .infinity)
        .background(
            LinearGradient(
                colors: [Color(hex: "4F46E5"), Color(hex: "6D28D9"), Color(hex: "7C3AED")],
                startPoint: .leading,
                endPoint: .trailing
            )
        )
    }
}

#Preview {
    DocumentPreviewHeaderView(
        fileName: "Yuan Jianjun.txt",
        fileTypeLabel: "TXT · 2.4 KB",
        isFavorite: false,
        onBackTap: {},
        onFavoriteTap: {}
    )
}
