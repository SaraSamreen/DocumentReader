//
//  ScanTextToPDFView.swift
//  DocumentReader
//
//  Created by Mac on 20/07/2026.
//

import SwiftUI

struct ScanTextToPDFView: View {
    @StateObject private var viewModel = ScanTextToPDFViewModel()
    @Environment(\.dismiss) private var dismiss
    let onFinish: (UIImage, String, ScanTextToPDFMode) -> Void
    
    var body: some View {
        ZStack {
            CameraPreviewView(session: viewModel.cameraManager.session) { _ in }
                .ignoresSafeArea()
            
            ScanFrameOverlayView(isScanning: viewModel.isScanning)
            
            VStack(spacing: 20) {
                ScanTextToPDFTopBar(
                    title: "Scan Text to PDF",
                    subtitle: "Position document in frame",
                    isTorchOn: $viewModel.isTorchOn,
                    onBack: { dismiss() }
                )
                
                ScanModeToggle(mode: viewModel.mode) { newMode in
                    viewModel.selectMode(newMode)
                }
                
                Spacer()
                Text(viewModel.mode == .text
                     ? String(localized: "Align text inside the frame")
                     : String(localized: "Align barcode inside the frame"))
                .font(.system(size: 13))
                .foregroundStyle(.white.opacity(0.8))
                ScanTextToPDFBottomBar(
                    isScanning: viewModel.isScanning,
                    onScanTap: { viewModel.scan() }
                )
            }
        }
        .onAppear { viewModel.onAppear() }
        .onDisappear { viewModel.onDisappear() }
        .sheet(isPresented: $viewModel.isShowingResult) {
            if let image = viewModel.capturedImage {
                ScanResultView(
                    image: image,
                    mode: viewModel.mode,
                    recognizedText: viewModel.recognizedText,
                    recognizedBarcode: viewModel.recognizedBarcode,
                    onRetry: { viewModel.retryScan() },
                    onSave: {
                        let content = viewModel.mode == .text
                        ? (viewModel.recognizedText ?? "")
                        : (viewModel.recognizedBarcode ?? "")
                        onFinish(image, content, viewModel.mode)
                    }
                )
                .presentationDetents([.medium, .large])
            }
        }
        .alert(
            "Camera Error",
            isPresented: Binding(
                get: { viewModel.cameraError != nil },
                set: { isPresented in
                    if !isPresented { viewModel.clearCameraError() }
                }
            ),
            presenting: viewModel.cameraError
        ) { error in
            if case .authorizationDenied = error {
                Button("Open Settings") {
                    if let url = URL(string: UIApplication.openSettingsURLString) {
                        UIApplication.shared.open(url)
                    }
                }
                Button("Cancel", role: .cancel) { dismiss() }
            } else {
                Button("OK", role: .cancel) { }
            }
        } message: { error in
            Text(error.errorDescription ?? "Something went wrong with the camera.")
        }
    }
}

#Preview {
    ScanTextToPDFView(onFinish: { _, _, _ in })
}
