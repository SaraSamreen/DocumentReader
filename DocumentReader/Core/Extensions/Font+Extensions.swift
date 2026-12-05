//
//  Font+Extensions.swift
//  DocumentReader
//
//  Created by Mac on 09/07/2026.
//

import SwiftUI

extension Font {
    static func poppins(size: CGFloat, weight: PoppinsWeight = .regular, relativeTo textStyle: Font.TextStyle? = nil) -> Font {
        .custom(weight.fontName, size: size, relativeTo: textStyle ?? Self.inferredTextStyle(for: size))
    }
    
    private static func inferredTextStyle(for size: CGFloat) -> Font.TextStyle {
        switch size {
        case ..<11:      return .caption2
        case ..<12.5:    return .caption
        case ..<14:      return .footnote
        case ..<15.5:    return .subheadline
        case ..<17.5:    return .body
        case ..<19:      return .title3
        case ..<22:      return .title2
        default:         return .title
        }
    }
}
enum PoppinsWeight {
    case regular, medium, semibold, bold, extraBold
    
    var fontName: String {
        switch self {
        case .regular: return "Poppins-Regular"
        case .medium: return "Poppins-Medium"
        case .semibold: return "Poppins-SemiBold"
        case .bold: return "Poppins-Bold"
        case .extraBold: return "Poppins-ExtraBold"
        }
    }
}
