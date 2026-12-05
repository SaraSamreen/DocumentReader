//
//  MainMenuRowView.swift
//  DocumentReader
//
//  Created by Mac on 16/07/2026.
//

import SwiftUI

struct MainMenuRowView: View {
    let item: MainMenuItem
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(hex: item.tintColor).opacity(0.10))
                        .frame(width: 40, height: 40)

                    Image(systemName: item.icon)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(Color(hex: item.tintColor))
                }

                Text(LocalizedStringKey(item.title))
                    .font(.poppins(size: 14.5, weight: isSelected ? .bold : .semibold))
                    .foregroundColor(isSelected ? Color(hex: "4F46E5") : Color(hex: "374151"))

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color(hex: "#4F46E5"))
            }
            .padding(.vertical, 12)
            .padding(.horizontal, 12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected ? Color(hex: "4F46E5").opacity(0.08) : Color.clear)
            )
            .overlay(
                HStack {
                    if isSelected {
                        RoundedRectangle(cornerRadius: 2)
                            .fill(Color(hex: "#4F46E5"))
                            .frame(width: 3, height: 24)
                    }
                    Spacer()
                }
            )
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    VStack(spacing: 8) {
        MainMenuRowView(
            item: MainMenuItem(type: .shareApp, icon: "square.and.arrow.up", title: "Share App", tintColor: "10B981"),
            isSelected: false,
            onTap: {}
        )
    }
    .padding()
}
