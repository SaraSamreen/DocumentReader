//
//  FileTypeCategory.swift
//  DocumentReader
//
//  Created by Mac on 10/07/2026.

import SwiftUI

enum FileType: String {
    case all, pdf, word, excel, ppt, txt, favorites, camScanner, textToPDF
}

struct FileTypeCategory: Identifiable {
    let id = UUID()
    let type: FileType
    let title: String
    let iconName: String
    let iconColor: Color
    let backgroundColor: Color
}

extension FileTypeCategory {
    static let allCategories: [FileTypeCategory] = [
        FileTypeCategory(type: .all, title: "All", iconName: "doc", iconColor: Color(hex: "4F46E5"), backgroundColor: Color(hex: "4F46E5").opacity(0.1)),
        FileTypeCategory(type: .pdf, title: "PDF", iconName: "doc.text", iconColor: Color(hex: "EF4444"), backgroundColor: Color(hex: "EF4444").opacity(0.1)),
        FileTypeCategory(type: .word, title: "Word", iconName: "doc.text", iconColor: Color(hex: "3B82F6"), backgroundColor: Color(hex: "3B82F6").opacity(0.1)),
        FileTypeCategory(type: .excel, title: "Excel", iconName: "doc.text", iconColor: Color(hex: "22C55E"), backgroundColor: Color(hex: "22C55E").opacity(0.1)),
        FileTypeCategory(type: .ppt, title: "PPT", iconName: "doc.text", iconColor: Color(hex: "F97316"), backgroundColor: Color(hex: "F97316").opacity(0.1)),
        FileTypeCategory(type: .txt, title: "TXT", iconName: "doc.plaintext", iconColor: Color(hex: "6B7280"), backgroundColor: Color(hex: "6B7280").opacity(0.1)),
        FileTypeCategory(type: .favorites, title: "Favorites", iconName: "star", iconColor: Color(hex: "F59E0B"), backgroundColor: Color(hex: "F59E0B").opacity(0.1)),
        FileTypeCategory(type: .camScanner, title: "CamScanner", iconName: "viewfinder", iconColor: Color(hex: "14B8A6"), backgroundColor: Color(hex: "14B8A6").opacity(0.1)),
        FileTypeCategory(type: .textToPDF, title: "Text to PDF", iconName: "doc.on.doc", iconColor: Color(hex: "8B5CF6"), backgroundColor: Color(hex: "8B5CF6").opacity(0.1))
    ]
}
