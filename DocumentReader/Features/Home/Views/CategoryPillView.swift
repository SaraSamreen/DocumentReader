//
//  CategoryPillView.swift
//  DocumentReader
//
//  Created by Mac on 10/07/2026.
//

import SwiftUI

struct CategoryPillView: View {
    let category: FileTypeCategory
    let isSelected: Bool
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: category.iconName)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(isSelected ? .white : category.iconColor)
            
            Text(category.title)
                .font(.poppins(size: 12, weight: .semibold))
                .foregroundColor(isSelected ? .white : Color(hex: "374151"))
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(isSelected ? Color(hex: "4F46E5") : Color.white)
        .cornerRadius(22)
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color(hex: "E5E7EB"), lineWidth: 1)
        )
    }
}

#Preview {
    HStack {
        CategoryPillView(category: FileTypeCategory.allCategories[0], isSelected: true)
        CategoryPillView(category: FileTypeCategory.allCategories[1], isSelected: false)
    }
    .padding()
}
