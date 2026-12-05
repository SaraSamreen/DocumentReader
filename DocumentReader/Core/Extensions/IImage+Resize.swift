//
//  IImage+Resize.swift
//  DocumentReader
//
//  Created by Mac on 23/07/2026.
//

import UIKit

extension UIImage {
    func downscaled(maxDimension: CGFloat = 2500) -> UIImage {
        let largest = max(size.width, size.height)
        guard largest > maxDimension else { return self }
        let scale = maxDimension / largest
        let newSize = CGSize(width: size.width * scale, height: size.height * scale)
        let renderer = UIGraphicsImageRenderer(size: newSize)
        return renderer.image { _ in draw(in: CGRect(origin: .zero, size: newSize)) }
    }
}
