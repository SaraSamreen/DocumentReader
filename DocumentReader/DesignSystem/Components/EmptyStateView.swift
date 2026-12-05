//
//  EmptyStateView.swift
//  DocumentReader
//
//  Created by Mac on 10/07/2026.
//

import SwiftUI

struct EmptyStateView: View {
    var title: LocalizedStringKey = "No documents found"
    var subtitle: LocalizedStringKey = "Tap the folder icon above to pick a folder"
    
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "folder.fill")
                .font(.system(size: 28))
                .foregroundColor(Color(hex: "6366F1"))
                .frame(width: 52, height: 52)
                .background(Color(hex: "E0E7FF"))
                .cornerRadius(16)
            
            Text(title)
                .font(.poppins(size: 13, weight: .semibold))
                .foregroundColor(Color(hex: "374151"))
            
            Text(subtitle)
                .font(.poppins(size: 11.5, weight: .regular))
                .foregroundColor(Color(hex: "9CA3AF"))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }
}
