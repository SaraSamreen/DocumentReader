//
//  Locale+Extensions.swift
//  DocumentReader
//
//  Created by Mac on 16/07/2026.
//

import SwiftUI

extension Locale {
    static func layoutDirection(for code: String) -> LayoutDirection {
        Locale.Language(identifier: code).characterDirection == .rightToLeft
            ? .rightToLeft
            : .leftToRight
    }
}
