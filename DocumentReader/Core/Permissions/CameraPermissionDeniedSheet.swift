//
//  CameraPermissionDeniedSheet.swift
//  DocumentReader
//
//  Created by Mac on 24/07/2026.
//

import SwiftUI

struct CameraPermissionDeniedSheet: View {
    var onOpenSettings: () -> Void
    var onNotNowTap: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 12) {
                Image(systemName: "camera.fill")
                    .font(.system(size: 24))
                    .foregroundColor(.white)
                    .frame(width: 54, height: 54)
                    .background(Color.white.opacity(0.15))
                    .cornerRadius(16)

                Text("Camera Access Needed")
                    .font(.poppins(size: 17, weight: .extraBold))
                    .foregroundColor(.white)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(22)
            .background(GradientHeaderBackground())

            VStack(alignment: .leading, spacing: 20) {
                Text("Document Reader needs camera access to scan documents. You can enable it anytime in Settings.")
                    .font(.poppins(size: 13, weight: .regular))
                    .foregroundColor(Color(hex: "6B7280"))

                HStack(spacing: 12) {
                    Button(action: onNotNowTap) {
                        Text("Not Now")
                            .font(.poppins(size: 13.5, weight: .semibold))
                            .foregroundColor(Color(hex: "6366F1"))
                            .frame(maxWidth: .infinity)
                            .frame(height: 49)
                            .background(Color(hex: "E0E0F8"))
                            .cornerRadius(14)
                    }

                    Button(action: onOpenSettings) {
                        Text("Open Settings")
                            .font(.poppins(size: 13.5, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 49)
                            .background(
                                LinearGradient(
                                    colors: [Color(hex: "4F46E5"), Color(hex: "7C3AED")],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(14)
                    }
                }
            }
            .padding(22)
        }
        .background(Color.white)
        .cornerRadius(24)
    }
}

#Preview {
    CameraPermissionDeniedSheet(onOpenSettings: {}, onNotNowTap: {})
}
