//
//  FilePermissionStatus.swift
//  DocumentReader
//
//  Created by Mac on 10/07/2026.
//

import Foundation

/// Manages the persisted file access permission state.
enum FilePermissionStatus {
    private static let key = "hasGrantedFileAccess"
    
    static var hasGranted: Bool {
        get { UserDefaults.standard.bool(forKey: key) }
        set { UserDefaults.standard.set(newValue, forKey: key) }
    }
}

