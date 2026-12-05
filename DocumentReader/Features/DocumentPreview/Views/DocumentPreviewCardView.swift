//
//  DocumentPreviewCardView.swift
//  DocumentReader
//
//  Created by Mac on 16/07/2026.
//

import SwiftUI

struct DocumentPreviewCardView: View {
    let file: DocumentFile
    let content: String
    let currentPage: Int
    let onPageCountResolved: (Int) -> Void

    var body: some View {
        ZStack(alignment: .topLeading) {
            
            // Render preview differently based on document type.
            Group {
                if file.type == .txt {
                    ScrollView {
                        Text(content)
                            .font(.poppins(size: 14, weight: .regular))
                            .foregroundColor(Color(hex: "0F0A2C"))
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(20)
                    }
                } else if file.type == .pdf {
                    PDFPageView(url: file.url, currentPage: currentPage, onPageCountResolved: onPageCountResolved)
                } else {
                    QuickLookPreview(url: file.url)
                }
            }

            cornerBracket
                .rotationEffect(.degrees(0))
                .frame(width: 14, height: 14, alignment: .topLeading)
                .padding(12)
                .offset(y: 16)

            cornerBracket
                .rotationEffect(.degrees(90))
                .frame(width: 14, height: 14, alignment: .topLeading)
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .topTrailing)
                .offset(y: 16)

            cornerBracket
                .rotationEffect(.degrees(270))
                .frame(width: 14, height: 14, alignment: .topLeading)
                .padding(12)
                .frame(maxHeight: .infinity, alignment: .bottomLeading)
                .offset(y: -16)

            cornerBracket
                .rotationEffect(.degrees(180))
                .frame(width: 14, height: 14, alignment: .topLeading)
                .padding(12)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                .offset(y: -16)
        }
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color(hex: "D1D5DB"), lineWidth: 1.4)
        )
        .padding(16)
    }

    /// Creates a reusable L-shaped corner decoration used on the preview card.
    private var cornerBracket: some View {
        Path { path in
            path.move(to: CGPoint(x: 0, y: 14))
            path.addLine(to: CGPoint(x: 0, y: 0))
            path.addLine(to: CGPoint(x: 14, y: 0))
        }
        .stroke(Color(hex: "D1D5DB"), style: StrokeStyle(lineWidth: 1.4, lineCap: .round))
    }
}

#Preview {
    DocumentPreviewCardView(
        file: DocumentFile(name: "Yuan Jianjun.txt", sizeInKB: 2.4, dateAdded: Date(), type: .txt, isFavorite: false, url: URL(fileURLWithPath: "/nonexistent/x.txt")),
        content: """
        Yuan Jianjun

        PERSONAL INFORMATION

        Full Name: Yuan Jianjun (袁建军)
        Date of Birth: March 14, 1988
        """,
        currentPage: 1,
        onPageCountResolved: { _ in }
    )
    .background(Color(hex: "4F46E5").opacity(0.08))
}
