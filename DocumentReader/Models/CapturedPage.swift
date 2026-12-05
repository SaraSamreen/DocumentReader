//
//  CapturedPage.swift
//  DocumentReader
//
//  Created by Mac on 20/07/2026.
//

//Represents a single scanned page
import UIKit

struct CapturedPage: Identifiable {
    let id = UUID()
    let image: UIImage
    let capturedAt: Date

    init(image: UIImage, capturedAt: Date = Date()) {
        self.image = image
        self.capturedAt = capturedAt
    }
}
