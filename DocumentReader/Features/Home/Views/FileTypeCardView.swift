//
//  FileTypeCardView.swift
//  DocumentReader
//
//  Created by Mac on 10/07/2026.
//

import SwiftUI

struct FileTypeCardView: View {
    let category: FileTypeCategory
    let fileCount: Int
    let isSelected: Bool
    
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: category.iconName)
                .font(.system(size: 20, weight: .medium))
                .foregroundColor(category.iconColor)
                .frame(width: 44, height: 44)
                .background(category.backgroundColor)
                .cornerRadius(12)
            
            Text(category.title)
                .font(.poppins(size: 11, weight: .medium))
                .foregroundColor(Color(hex: "#4B5563"))
            
            Text("\(fileCount) file\(fileCount == 1 ? "" : "s")")
                .font(.poppins(size: 10, weight: .medium))
                .foregroundColor(Color(hex: "9CA3AF"))
        }
        
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(isSelected ? Color(hex: "4F46E5") : Color.clear, lineWidth: 2)
        )
    }
}

#Preview {
    FileTypeCardView(
        category: FileTypeCategory.allCategories[0],
        fileCount: 1,
        isSelected: true
    )
    .padding()
}
