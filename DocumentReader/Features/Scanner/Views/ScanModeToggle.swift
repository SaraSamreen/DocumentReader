//
//  ScanModeToggle.swift
//  DocumentReader
//
//  Created by Mac on 20/07/2026.
//

import SwiftUI

struct ScanModeToggle: View {
    let mode: ScanTextToPDFMode
    let onSelect: (ScanTextToPDFMode) -> Void

    var body: some View {
        HStack(spacing: 8) {
            segment(title: "TEXT", systemImage: "line.3.horizontal", target: .text)
            segment(title: "BARCODE / QR", systemImage: "qrcode", target: .barcode)
        }
        .padding(4)
        .background(.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 14))
        .padding(.horizontal, 16)
    }

    private func segment(title: LocalizedStringKey, systemImage: String, target: ScanTextToPDFMode) -> some View {
        let isSelected = mode == target
        return Button {
            onSelect(target)
        } label: {
            HStack(spacing: 6) {
                Image(systemName: systemImage)
                    .font(.system(size: 12, weight: .bold))
                Text(title)
                    .font(.system(size: 13, weight: .bold))
            }
            .foregroundStyle(isSelected ? .white : .white.opacity(0.5))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .background(isSelected ? Color(hex: "4F46E5") : Color.clear, in: RoundedRectangle(cornerRadius: 11))
        }
    }
}
