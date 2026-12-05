//
//  ScanTextToPDFViewModel.swift
//  DocumentReader
//
//  Created by Mac on 20/07/2026.
//


import SwiftUI
import AVFoundation
@preconcurrency import Vision
import Combine

enum ScanTextToPDFMode {
    case text
    case barcode
}

@MainActor
final class ScanTextToPDFViewModel: ObservableObject {

    // MARK: - Published state the View renders
    @Published private(set) var capturedImage: UIImage?
    @Published var isShowingResult = false
    @Published var mode: ScanTextToPDFMode = .text
    @Published var isTorchOn = false {
        didSet { cameraManager.isTorchOn = isTorchOn }
    }
    @Published private(set) var isScanning = false
    @Published private(set) var recognizedText: String?
    @Published private(set) var recognizedBarcode: String?
    @Published var cameraError: CameraError?
    @Published private(set) var recognitionError: String?

    // MARK: - Dependencies
    let cameraManager = CameraSessionManager()
    private var cancellables = Set<AnyCancellable>()

    init() {
        cameraManager.$error
            .compactMap { $0 }
            .assign(to: &$cameraError)
    }

    // MARK: - Lifecycle
    func onAppear() {
        cameraManager.start()
    }

    func onDisappear() {
        cameraManager.stopSession()
    }

    // MARK: - Mode switching
    func selectMode(_ newMode: ScanTextToPDFMode) {
        mode = newMode
        recognizedText = nil
        recognizedBarcode = nil
    }

    func retryScan() {
        isShowingResult = false
        recognizedText = nil
        recognizedBarcode = nil
        recognitionError = nil
        capturedImage = nil
    }
    
        func clearCameraError() {
            cameraError = nil
        }

    // MARK: - Scanning
    func scan() {
        guard !isScanning else { return }
        isScanning = true

        cameraManager.capturePhoto { [weak self] result in
            Task { @MainActor [weak self] in
                guard let self else { return }
                switch result {
                case .success(let image):
                    self.capturedImage = image.downscaled()
                    switch self.mode {
                    case .text:
                        self.recognizeText(in: image)
                    case .barcode:
                        self.recognizeBarcode(in: image)
                    }
                case .failure(let error):
                    self.cameraError = error
                    self.isScanning = false
                }
            }
        }
    }

    private func recognizeText(in image: UIImage) {
        let request = VNRecognizeTextRequest { [weak self] request, error in
            Task { @MainActor [weak self] in
                guard let self else { return }
                self.isScanning = false
                if let error {
                    self.recognitionError = error.localizedDescription
                } else if let observations = request.results as? [VNRecognizedTextObservation] {
                    let lines = observations.compactMap { $0.topCandidates(1).first?.string }
                    self.recognizedText = lines.joined(separator: "\n")
                }
                self.isShowingResult = true
            }
        }
        request.recognitionLevel = .accurate
        request.usesLanguageCorrection = true

        let preferred = LanguagePreference.current
        let preferredBaseLanguage = preferred.split(separator: "-").first.map(String.init) ?? preferred

        if let supported = try? request.supportedRecognitionLanguages(),
           let matched = supported.first(where: { $0.hasPrefix(preferredBaseLanguage) }) {
            request.recognitionLanguages = matched.hasPrefix("en") ? [matched] : [matched, "en"]
        } else {
            #if DEBUG
            print("⚠️ No Vision recognition language match for preference: \(preferred)")
            #endif
        }

        performVisionRequest(request, on: image)
    }

    private func recognizeBarcode(in image: UIImage) {
        let request = VNDetectBarcodesRequest { [weak self] request, error in
            Task { @MainActor [weak self] in
                guard let self else { return }
                self.isScanning = false
                if let error {
                    self.recognitionError = error.localizedDescription
                } else if let results = request.results as? [VNBarcodeObservation], let first = results.first {
                    self.recognizedBarcode = first.payloadStringValue
                }
                self.isShowingResult = true
            }
        }
        performVisionRequest(request, on: image)
    }

    private func performVisionRequest(_ request: VNRequest, on image: UIImage) {
        guard let cgImage = image.cgImage else {
            isScanning = false
            recognitionError = "Couldn't read the captured image."
            isShowingResult = true
            return
        }

        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            let handler = VNImageRequestHandler(
                cgImage: cgImage,
                orientation: CGImagePropertyOrientation(image.imageOrientation)
            )
            do {
                try handler.perform([request])
            } catch {
                Task { @MainActor [weak self] in
                    guard let self else { return }
                    self.isScanning = false
                    self.recognitionError = error.localizedDescription
                    self.isShowingResult = true
                }
            }
        }
    }
}
