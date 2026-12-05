//
//  PDFScanProcessor.swift
//  DocumentReader
//
//  Created by Mac on 21/07/2026.
//

import UIKit
import CoreText

nonisolated struct PDFScanProcessor {

    private static let pageBounds = CGRect(x: 0, y: 0, width: 520, height: 850)
    private static let textInset: CGFloat = 48

    nonisolated func renderPDF(from images: [UIImage]) -> Data {
        let contentInset: CGFloat = 24
        let renderer = UIGraphicsPDFRenderer(bounds: Self.pageBounds)
        return renderer.pdfData { context in
            for image in images {
                autoreleasepool {
                    context.beginPage()
                    let compressed = image.jpegData(compressionQuality: 0.7)
                        .flatMap(UIImage.init(data:)) ?? image
                    let contentRect = Self.pageBounds.insetBy(dx: contentInset, dy: contentInset)
                    compressed.draw(in: aspectFitRect(for: compressed.size, in: contentRect))
                }
            }
        }
    }

    /// Renders `text` across as many pages as needed using CoreText.
    nonisolated func renderTextPDF(_ text: String) -> Data {
        let bounds = Self.pageBounds
        let textRect = bounds.insetBy(dx: Self.textInset, dy: Self.textInset)

        let attributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.systemFont(ofSize: 13),
            .foregroundColor: UIColor.black
        ]
        let attributedString = NSAttributedString(string: text, attributes: attributes)
        let framesetter = CTFramesetterCreateWithAttributedString(attributedString)
        let fullLength = attributedString.length
        
        let flippedRect = CGRect(
            x: textRect.minX,
            y: bounds.height - textRect.maxY,
            width: textRect.width,
            height: textRect.height
        )
        let path = CGPath(rect: flippedRect, transform: nil)

        let renderer = UIGraphicsPDFRenderer(bounds: bounds)
        return renderer.pdfData { context in
            var location = 0

            repeat {
                context.beginPage()

                let frame = CTFramesetterCreateFrame(
                    framesetter, CFRange(location: location, length: 0), path, nil
                )

                let cgContext = context.cgContext
                cgContext.saveGState()
                cgContext.translateBy(x: 0, y: bounds.height)
                cgContext.scaleBy(x: 1, y: -1)
                CTFrameDraw(frame, cgContext)
                cgContext.restoreGState()

                let visibleRange = CTFrameGetVisibleStringRange(frame)
                guard visibleRange.length > 0 else { break }
                location = visibleRange.location + visibleRange.length
            } while location < fullLength

        }
    }

    /// Scales the image to fit inside `bounds` without distortion, centered.
    nonisolated private func aspectFitRect(for imageSize: CGSize, in bounds: CGRect) -> CGRect {
        guard imageSize.width > 0, imageSize.height > 0 else { return bounds }
        let scale = min(bounds.width / imageSize.width, bounds.height / imageSize.height)
        let size = CGSize(width: imageSize.width * scale, height: imageSize.height * scale)
        return CGRect(
            x: bounds.midX - size.width / 2,
            y: bounds.midY - size.height / 2,
            width: size.width,
            height: size.height
        )
    }
}
