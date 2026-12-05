//
//  OverlaySheetModifier.swift
//  DocumentReader
//
//  Created by Mac on 21/07/2026.
//

import SwiftUI

struct OverlaySheetModifier<SheetContent: View>: ViewModifier {
    @Binding var isPresented: Bool
    var dismissOnTapOutside: Bool = true
    var contentTransition: AnyTransition = .scale.combined(with: .opacity)
    @ViewBuilder var sheetContent: () -> SheetContent
    
    func body(content: Content) -> some View {
        content.overlay {
            if isPresented {
                Color(hex: "0F0A2C").opacity(0.65)
                    .ignoresSafeArea()
                    .onTapGesture {
                        if dismissOnTapOutside {
                            isPresented = false
                        }
                    }
                    .transition(.opacity)
                
                sheetContent()
                    .transition(contentTransition)
            }
        }
    }
}

extension View {
    func overlaySheet<Content: View>(
        isPresented: Binding<Bool>,
        dismissOnTapOutside: Bool = true,
        contentTransition: AnyTransition = .scale.combined(with: .opacity),
        @ViewBuilder content: @escaping () -> Content
    ) -> some View {
        modifier(OverlaySheetModifier(
            isPresented: isPresented,
            dismissOnTapOutside: dismissOnTapOutside,
            contentTransition: contentTransition,
            sheetContent: content
        ))
    }
}
