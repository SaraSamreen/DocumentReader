//
//  DocumentReaderApp.swift
//  DocumentReader
//
//  Created by Mac on 08/07/2026.
//

import SwiftUI
import IQKeyboardManagerSwift
import IQKeyboardToolbarManager

@main
struct DocumentReaderApp: App {
    init() {
        configureKeyboard()
    }
    var body: some Scene {
        WindowGroup {
            MainView()
                .preferredColorScheme(.light)
                .dynamicTypeSize(...DynamicTypeSize.accessibility1)
        }
    }
    private func configureKeyboard() {
        IQKeyboardManager.shared.isEnabled = true
        IQKeyboardManager.shared.resignOnTouchOutside = true
        IQKeyboardToolbarManager.shared.isEnabled = true
    }
}
