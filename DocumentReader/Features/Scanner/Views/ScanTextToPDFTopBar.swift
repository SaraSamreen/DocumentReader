//
//  ScanTextToPDFTopBar.swift
//  DocumentReader
//
//  Created by Mac on 23/07/2026.
//

import SwiftUI

struct ScanTextToPDFTopBar: View {
    let title: LocalizedStringKey      
    let subtitle: LocalizedStringKey
    @Binding var isTorchOn: Bool
    let onBack: () -> Void

    var body: some View {
        HStack {
            Button(action: onBack) {
                Image(systemName: "xmark")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 36, height: 36)
                    .background(.black.opacity(0.4), in: Circle())
            }
            .accessibilityLabel("Close")

            Spacer()

            VStack(spacing: 2) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                Text(subtitle)
                    .font(.system(size: 12))
                    .foregroundStyle(.white.opacity(0.7))
            }
            .accessibilityElement(children: .combine)

            Spacer()

            Button {
                isTorchOn.toggle()
            } label: {
                Image(systemName: isTorchOn ? "bolt.fill" : "bolt.slash.fill")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 36, height: 36)
                    .background(.black.opacity(0.4), in: Circle())
            }
            .accessibilityLabel(isTorchOn ? "Turn Off Flashlight" : "Turn On Flashlight")
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }
}

#Preview {
    ScanTextToPDFTopBar(
        title: "Scan Text to PDF",
        subtitle: "Position document in frame",
        isTorchOn: .constant(false),
        onBack: {}
    )
}
