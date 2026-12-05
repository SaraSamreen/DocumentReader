//
//  PDFPageView.swift
//  DocumentReader
//
//  Created by Mac on 22/07/2026.
//

import SwiftUI
import PDFKit

struct PDFPageView: UIViewRepresentable {
    let url: URL
    let currentPage: Int
    let onPageCountResolved: (Int) -> Void

    func makeUIView(context: Context) -> PDFView {
        let view = PDFView()
        view.autoScales = true
        view.displayMode = .singlePage
        view.displayDirection = .vertical
        view.backgroundColor = .clear

        if let document = PDFDocument(url: url) {
            view.document = document
            DispatchQueue.main.async {
                onPageCountResolved(document.pageCount)
            }
        }
        return view
    }

    func updateUIView(_ uiView: PDFView, context: Context) {
        guard let document = uiView.document,
              currentPage >= 1,
              currentPage <= document.pageCount,
              let page = document.page(at: currentPage - 1) else {
            return
        }
        uiView.go(to: page)
    }
}
