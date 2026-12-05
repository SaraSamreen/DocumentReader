//
//  ScanFrameOverlayView.swift
//  DocumentReader
//
//  Created by Mac on 20/07/2026.
//

import SwiftUI

struct ScanFrameOverlayView: View {
    let isScanning: Bool

    private let cornerLength: CGFloat = 28
    private let cornerThickness: CGFloat = 4

    var body: some View {
        GeometryReader { geo in
            let frameWidth = geo.size.width * 0.82
            let frameHeight = frameWidth * 1.3

            ZStack {
                CornerBracketsShape(cornerLength: cornerLength)
                    .stroke(Color(hex: "F59E0B"), style: StrokeStyle(lineWidth: cornerThickness, lineCap: .round))
                    .frame(width: frameWidth, height: frameHeight)

                if isScanning {
                    VStack {
                        Spacer()
                        scanningPill
                            .offset(y: frameHeight / 2 - 190)
                    }
                    .frame(height: frameHeight)
                }
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
    }

    private var scanningPill: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(Color(hex: "F59E0B"))
                .frame(width: 6, height: 6)
            Text("SCANNING")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(.white)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
        .background(.black.opacity(0.6), in: Capsule())
    }
}

/// Draws all four "L"-shaped corner brackets directly from the shape's
private struct CornerBracketsShape: Shape {
    let cornerLength: CGFloat

    func path(in rect: CGRect) -> Path {
        var path = Path()

        // Top-left
        path.move(to: CGPoint(x: rect.minX, y: rect.minY + cornerLength))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.minX + cornerLength, y: rect.minY))

        // Top-right
        path.move(to: CGPoint(x: rect.maxX - cornerLength, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY + cornerLength))

        // Bottom-right
        path.move(to: CGPoint(x: rect.maxX, y: rect.maxY - cornerLength))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.maxX - cornerLength, y: rect.maxY))

        // Bottom-left
        path.move(to: CGPoint(x: rect.minX + cornerLength, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY - cornerLength))

        return path
    }
}
