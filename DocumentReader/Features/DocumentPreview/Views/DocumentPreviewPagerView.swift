//
//  DocumentPreviewPagerView.swift
//  DocumentReader
//
//  Created by Mac on 16/07/2026.
//

import SwiftUI

/// Pagination control for navigating between document pages.
struct DocumentPreviewPagerView: View {
    let currentPage: Int
    let totalPages: Int
    let onPrevious: () -> Void
    let onNext: () -> Void

    var body: some View {
        HStack(spacing: 16) {
            pagerButton(icon: "chevron.left", enabled: currentPage > 1, action: onPrevious)

            HStack(spacing: 6) {
                Image(systemName: "doc")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(Color(hex: "4F46E5"))

                Text("\(currentPage) / \(totalPages)")
                    .font(.poppins(size: 14, weight: .bold))
                    .foregroundColor(Color(hex: "4F46E5"))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(Capsule().fill(Color(hex: "4F46E5").opacity(0.1)))
            .overlay(
                Capsule()
                    .stroke(Color(hex: "4F46E5").opacity(0.18), lineWidth: 1)
            )

            pagerButton(icon: "chevron.right", enabled: currentPage < totalPages, action: onNext)
        }
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity)
        .background(Color.white)
    }

    private func pagerButton(icon: String, enabled: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(enabled ? Color(hex: "4F46E5") : Color(hex: "C7C3E0"))
                .frame(width: 36, height: 36)
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color(hex: "#F5F4FF"))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color(hex: "EBEBF5"), lineWidth: 1)
                )
        }
        .disabled(!enabled)
        .accessibilityLabel(icon == "chevron.left" ? "Previous Page" : "Next Page")
    }
}

#Preview {
    DocumentPreviewPagerView(currentPage: 1, totalPages: 1, onPrevious: {}, onNext: {})
}
