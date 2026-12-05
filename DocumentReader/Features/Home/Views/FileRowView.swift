//
//  FileRowView.swift
//  DocumentReader
//
//  Created by Mac on 10/07/2026.
//

import SwiftUI

struct FileRowView: View {
    let file: DocumentFile
    var onFavoriteTap: () -> Void
    var onRowTap: () -> Void = {}
    var onDelete: () -> Void = {}

    @State private var offset: CGFloat = 0
    @State private var isSwiped = false
    @State private var showDeleteConfirmation = false

    private let deleteButtonWidth: CGFloat = 76

    var body: some View {
        ZStack {
            HStack {
                Spacer()
                Button(action: { showDeleteConfirmation = true }) {
                    VStack(spacing: 4) {
                        Image(systemName: "trash.fill")
                            .font(.system(size: 16))
                        Text("Delete")
                            .font(.poppins(size: 11, weight: .semibold))
                    }
                    .foregroundColor(.white)
                    .frame(width: deleteButtonWidth)
                    .frame(maxHeight: .infinity)
                }
            }
            .background(Color(hex: "EF4444"))
            .cornerRadius(16)

            rowContent
                .offset(x: offset)
                .simultaneousGesture(dragGesture)
        }
        
        .accessibilityAction(named: "Delete") {         
                showDeleteConfirmation = true
            }
        
        .confirmationDialog(
            "Delete \"\(file.name)\"?",
            isPresented: $showDeleteConfirmation,
            titleVisibility: .visible
        )
        {
            Button("Delete", role: .destructive) {
                onDelete()
            }
            Button("Cancel", role: .cancel) {
                resetSwipe()
            }
        } message: {
            Text("This action cannot be undone.")
        }
    }

    private var rowContent: some View {
            HStack(spacing: 12) {
                Group {
                    Image(systemName: "doc.text.fill")
                        .font(.system(size: 18))
                        .foregroundColor(iconColor)
                        .frame(width: 44, height: 52)
                        .background(iconColor.opacity(0.1))
                        .cornerRadius(12)

                    VStack(alignment: .leading, spacing: 4) {
                        Text(file.name)
                            .font(.poppins(size: 13.5, weight: .semibold))
                            .foregroundColor(Color(hex: "0F0A2C"))
                            .lineLimit(1)

                        HStack(spacing: 6) {
                            Text("\(file.sizeInKB.formatted(.number.precision(.fractionLength(1)))) KB")
                                .font(.poppins(size: 11, weight: .regular))
                                .foregroundColor(Color(hex: "9CA3AF"))

                            Text("•")
                                .foregroundColor(Color(hex: "D1D5DB"))

                            Text(file.dateAdded, style: .date)
                                .font(.poppins(size: 11, weight: .regular))
                                .foregroundColor(Color(hex: "9CA3AF"))

                            Text(file.type.rawValue.uppercased())
                                .font(.poppins(size: 9.5, weight: .bold))
                                .foregroundColor(iconColor)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 2)
                                .background(iconColor.opacity(0.1))
                                .cornerRadius(6)
                        }
                    }
                }
                .accessibilityElement(children: .combine)
                .accessibilityLabel("\(file.name), \(file.type.rawValue.uppercased()), \(file.sizeInKB.formatted(.number.precision(.fractionLength(1)))) kilobytes")

                Spacer()

                Button(action: onFavoriteTap) {
                    Image(systemName: file.isFavorite ? "star.fill" : "star")
                        .foregroundColor(file.isFavorite ? Color(hex: "F59E0B") : Color(hex: "D1D5DB"))
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel(file.isFavorite ? "Remove from Favorites" : "Add to Favorites")
            }
            .padding(12)
            .background(Color.white)
            .cornerRadius(16)
            .contentShape(Rectangle())
            .onTapGesture {
                if isSwiped {
                    resetSwipe()
                } else {
                    onRowTap()
                }
            }
        }

    private var dragGesture: some Gesture {
        DragGesture(minimumDistance: 20)
            .onChanged { value in
                let h = value.translation.width
                let v = value.translation.height
                guard abs(h) > abs(v) * 1.5 else { return }

                guard h < 0 || isSwiped else {
                    offset = 0
                    return
                }
                offset = max(-deleteButtonWidth, min(0, h + (isSwiped ? -deleteButtonWidth : 0)))
            }
            .onEnded { value in
                let h = value.translation.width
                let v = value.translation.height
                guard abs(h) > abs(v) * 1.5 else { return }

                withAnimation(.easeOut(duration: 0.2)) {
                    if offset < -deleteButtonWidth / 2 {
                        offset = -deleteButtonWidth
                        isSwiped = true
                    } else {
                        offset = 0
                        isSwiped = false
                    }
                }
            }
    }

    private func resetSwipe() {
        withAnimation(.easeOut(duration: 0.2)) {
            offset = 0
            isSwiped = false
        }
    }

    private var iconColor: Color {
        FileTypeCategory.allCategories.first(where: { $0.type == file.type })?.iconColor ?? Color(hex: "9CA3AF")
    }
}

#Preview {
    FileRowView(
        file: DocumentFile(
            name: "Resume_ABC_Full_Chain.xlsx",
            sizeInKB: 6.9,
            dateAdded: Date(),
            type: .excel,
            isFavorite: true,
            url: URL(fileURLWithPath: "/dev/null")
        ),
        onFavoriteTap: {}
    )
    .padding()
}
