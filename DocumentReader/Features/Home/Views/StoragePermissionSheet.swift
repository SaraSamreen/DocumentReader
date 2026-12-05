//
//  StoragePermissionSheet.swift
//  DocumentReader
//
//  Created by Mac on 10/07/2026.
//

import SwiftUI

struct StoragePermissionSheet: View {
    var onGrantTap: () -> Void
    var onNotNowTap: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 12) {
                Image(systemName: "checkmark.shield.fill")
                    .font(.system(size: 24))
                    .foregroundColor(.white)
                    .frame(width: 54, height: 54)
                    .background(Color.white.opacity(0.15))
                    .cornerRadius(16)
                
                Text("Storage Permission Required")
                    .font(.poppins(size: 17, weight: .extraBold))
                    .foregroundColor(.white)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(22)
            .background(GradientHeaderBackground())
            
            VStack(alignment: .leading, spacing: 20) {
                Text("Document Reader needs permission to access all your files so it can find and display your PDF, Word, Excel, PowerPoint, and text documents.")
                    .font(.poppins(size: 13, weight: .regular))
                    .foregroundColor(Color(hex: "6B7280"))
                
                VStack(spacing: 12) {
                    HStack {
                        Rectangle().fill(Color(hex: "#F0F0F8")).frame(height: 1)
                        Text("HOW TO ENABLE")
                            .font(.poppins(size: 10, weight: .bold))
                            .foregroundColor(Color(hex: "9CA3AF"))
                            .fixedSize()
                        Rectangle().fill(Color(hex: "#F0F0F8")).frame(height: 1)
                    }
                    
                    stepRow(number: 1, text: "Tap \"Grant Permission\" below")
                    stepRow(number: 2, text: "Choose the files or folder to import")
                    stepRow(number: 3, text: "Confirm your selection")
                }
                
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
                    
                    Button(action: onGrantTap) {
                        Text("Grant Permission")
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
    
    private func stepRow(number: Int, text: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text("\(number)")
                .font(.poppins(size: 11.5, weight: .bold))
                .foregroundColor(.white)
                .frame(width: 26, height: 26)
                .background(
            LinearGradient(
                colors: [Color(hex: "4F46E5"), Color(hex: "7C3AED")],
                startPoint: .leading,
                endPoint: .trailing
            )
        )
                .clipShape(Circle())
            
            Text(LocalizedStringKey(text))
                .font(.poppins(size: 13, weight: .regular))
                .foregroundColor(Color(hex: "374151"))
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#Preview {
    StoragePermissionSheet(onGrantTap: {}, onNotNowTap: {})
}
