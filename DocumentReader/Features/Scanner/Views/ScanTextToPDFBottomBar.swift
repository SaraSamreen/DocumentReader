//
//  ScanTextToPDFBottomBar.swift
//  DocumentReader
//
//  Created by Mac on 20/07/2026.
//

import SwiftUI

struct ScanTextToPDFBottomBar: View {
    let isScanning: Bool
    let onScanTap: () -> Void

    var body: some View {
        HStack {
            Spacer()

            Button(action: onScanTap) {
                VStack(spacing: 6) {
                    Image(systemName: "viewfinder")
                        .font(.system(size: 22, weight: .semibold))
                    Text("SCAN")
                        .font(.system(size: 11, weight: .bold))
                }
                .foregroundStyle(.white)
                .frame(width: 84, height: 84)
                .background(Color(hex: "F59E0B"), in: Circle())
                .shadow(color: Color(hex: "F59E0B").opacity(0.5), radius: isScanning ? 16 : 0)
            }

            Spacer()
        }
        .padding(.horizontal, 40)
        .padding(.bottom, 12)
    }
}
