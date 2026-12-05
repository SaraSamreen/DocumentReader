//
//  GradientHeaderBackground.swift
//  DocumentReader
//
//  Created by Mac on 10/07/2026.
//

import SwiftUI

struct HeaderCircle {
    let opacity: Double
    let size: CGFloat
    let offsetX: CGFloat
    let offsetY: CGFloat
}

struct GradientHeaderBackground: View {
    var gradientColors: [Color] = [Color(hex: "4F46E5"), Color(hex: "6D28D9"), Color(hex: "7C3AED")]
    var gradientStart: UnitPoint = .leading
    var gradientEnd: UnitPoint = .trailing
    
    var circles: [HeaderCircle] = [
        HeaderCircle(opacity: 0.07, size: 130, offsetX: 180, offsetY: -40),
        HeaderCircle(opacity: 0.05, size: 65, offsetX: 125, offsetY: 2),
        HeaderCircle(opacity: 0.05, size: 70, offsetX: -220, offsetY: 100)
    ]
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            ForEach(circles.indices, id: \.self) { index in
                Circle()
                    .fill(Color.white.opacity(circles[index].opacity))
                    .frame(width: circles[index].size, height: circles[index].size)
                    .offset(x: circles[index].offsetX, y: circles[index].offsetY)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            LinearGradient(
                colors: gradientColors,
                startPoint: gradientStart,
                endPoint: gradientEnd
            )
        )
        .ignoresSafeArea(edges: .top) 
        .clipped()
    }
}
