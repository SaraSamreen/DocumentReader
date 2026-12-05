//
//  ScanResultView.swift
//  DocumentReader
//
//  Created by Mac on 20/07/2026.
//

import SwiftUI

struct ScanResultView: View {
    let image: UIImage
    let mode: ScanTextToPDFMode
    let recognizedText: String?
    let recognizedBarcode: String?
    let onRetry: () -> Void
    let onSave: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Image(uiImage: image)
                .resizable()
                .scaledToFit()
                .frame(maxHeight: 260)
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 8) {
                Text(mode == .text ? "Recognized Text" : "Barcode Value")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(.secondary)

                ScrollView {
                    Text(resultText)
                        .font(.system(size: 15))
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .frame(maxHeight: 160)
            }
            .padding(16)
            .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 12))

            HStack(spacing: 12) {
                Button(action: onRetry) {
                    Text("Retry")
                        .font(.system(size: 15, weight: .semibold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 12))
                }
                .foregroundStyle(.primary)

                Button(action: onSave) {
                    Text("Save")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color(hex: "4F46E5"), in: RoundedRectangle(cornerRadius: 12))
                }
            }
        }
        .padding(20)
    }

    private var resultText: String {
        if mode == .text {
            return recognizedText?.isEmpty == false ? recognizedText! : "No text detected — try again with better lighting or framing."
        } else {
            return recognizedBarcode ?? "No barcode detected — try again."
        }
    }
}
