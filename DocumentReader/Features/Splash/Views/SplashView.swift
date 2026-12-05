//
//  SplashView.swift
//  DocumentReader
//
//  Created by Mac on 08/07/2026.
//

import SwiftUI

struct SplashView: View {
    
    @State private var isBlinking = false
    @StateObject private var viewModel = SplashViewModel()
    var onComplete: () -> Void
    
    private func dotOpacity(delay: Double) -> Double {
        isBlinking ? 0.3 : 1.0
    }
    
    var body: some View {
        VStack {
            Spacer()
                .frame(height: 51)
            
            // Icon + Title section
            VStack(spacing: 16){
                Image("AppLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 295.2, height: 249.38)
                Text("Document Reader")
                    .font(.poppins(size: 26, weight: .extraBold))
                    .foregroundColor(Color(hex: "0F0A2C"))
                Text("All your documents in one place")
                    .font(.poppins(size: 13.5, weight: .regular))
                    .foregroundColor(Color(hex: "6B7280"))
            }
            
            Spacer()
            
            //Bottom Section
            VStack(spacing: 12) {
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color(hex: "4F46E5").opacity(0.15))
                        .frame(width: 280, height: 4)
                    
                    RoundedRectangle(cornerRadius: 2)
                        .fill(
                            LinearGradient(
                                colors: [Color(hex: "4F46E5"), Color(hex: "7C3AED")],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: 280 * viewModel.progress, height: 4)
                        .shadow(color: Color(hex: "4F46E5").opacity(0.45), radius: 8)
                }
                
                HStack(spacing: 6) {
                    Circle()
                        .fill(Color(hex: "4F46E5"))
                        .frame(width: 6.27, height: 6.27)
                        .opacity(dotOpacity(delay: 0))
                    Circle()
                        .fill(Color(hex: "4F46E5"))
                        .frame(width: 8.4, height: 8.4)
                        .opacity(dotOpacity(delay: 0.2))
                    Circle()
                        .fill(Color(hex: "4F46E5"))
                        .frame(width: 9.18, height: 9.18)
                        .opacity(dotOpacity(delay: 0.4))
                }
                
                Text("Version 1.0.0")
                    .font(.poppins(size: 11, weight: .medium))
                    .foregroundColor(Color(hex: "9CA3AF"))
                    .padding(.top, 22)
            }
            
            .padding(.bottom, 48)
        }
        
        .onAppear {
            viewModel.startTimer(onComplete: onComplete)
            withAnimation(.easeInOut(duration: 0.6).repeatForever()) {
                isBlinking.toggle()
            }
        }
        
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(hex: "4F46E5").opacity(0.08))
    }
}

#Preview {
    SplashView(onComplete: {})
}
