//
//  PermissionGrantedSheet.swift
//  DocumentReader
//
//  Created by Mac on 10/07/2026.
//

import SwiftUI

struct PermissionGrantedSheet: View {
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 44))
                .foregroundColor(.white)
                .frame(width: 72, height: 72)
                .background(
                    LinearGradient(
                        colors: [Color(hex: "10B981"), Color(hex: "059669")],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .clipShape(Circle())
                .shadow(color: Color(hex: "10B981").opacity(0.4), radius: 20)
            
            Text("Permission Granted!")
                .font(.poppins(size: 16, weight: .extraBold))
                .foregroundColor(Color(hex: "0F0A2C"))
            
            Text("You can now access all your documents.")
                .font(.poppins(size: 12.5, weight: .regular))
                .foregroundColor(Color(hex: "6B7280"))
                .multilineTextAlignment(.center)
        }
        
        .padding(28)
        .frame(width: 280)
        .background(Color.white)
        .cornerRadius(20)
        .shadow(color: Color(hex: "10B981").opacity(0.2), radius: 20)
    }
}

#Preview {
    PermissionGrantedSheet()
}
