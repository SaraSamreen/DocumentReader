//
//  LanguageRowView.swift
//  DocumentReader
//
//  Created by Mac on 09/07/2026.
//

import SwiftUI

struct LanguageRowView: View {
    let language: LanguageOption
    let isSelected: Bool
    
    var body: some View {
        HStack {
            Circle()
                .fill(Color(hex: "4F46E5").opacity(0.08))
                .frame(width: 42, height: 42)
                .overlay(
                    Circle()
                        .stroke(Color(hex: "4F46E5").opacity(0.18), lineWidth: 1)
                )
                .overlay(
                    Text(language.flag)
                        .font(.system(size: 26))
                )
            
            VStack(alignment: .leading, spacing: 2) {
                Text(language.englishName)
                    .font(.poppins(size: 13.5, weight: .bold))
                    .foregroundColor(Color(hex: "0F0A2C"))
                Text(language.nativeName)
                    .font(.poppins(size: 11, weight: .regular))
                    .foregroundColor(Color(hex: "9CA3AF"))
            }
            .padding(.leading, 8)
            
            Spacer()
            
            Circle()
                .strokeBorder(isSelected ? Color(hex: "4F46E5") : Color(hex: "D1D5DB"), lineWidth: 2)
                .background(
                    Circle()
                        .fill(isSelected ? Color(hex: "4F46E5") : Color.clear)
                        .padding(5)
                )
                .frame(width: 22, height: 22)
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(isSelected ? Color(hex: "4F46E5") : Color(hex: "F0F0F8"), lineWidth: isSelected ? 1 : 1)
        )
    }
}

#Preview {
    LanguageRowView(language: LanguageOption.allLanguages[1], isSelected: true)
}
