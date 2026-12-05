//
//  CameraSessionManager.swift
//  DocumentReader
//
//  Created by Mac on 20/07/2026.
//

import AVFoundation
import UIKit
import Combine

enum CameraError: LocalizedError {
    case authorizationDenied
    case authorizationRestricted
    case deviceUnavailable
    case cannotAddInput
    case cannotAddOutput
    case captureFailed(Error)
    case sessionInterrupted
    case sessionRuntimeError(Error)

    var errorDescription: String? {
            switch self {
            case .authorizationDenied:
                return String(localized: "Camera access was denied. Enable it in Settings to scan documents.")
            case .authorizationRestricted:
                return String(localized: "Camera access is restricted on this device.")
            case .deviceUnavailable:
                return String(localized: "No camera is available on this device.")
            case .cannotAddInput:
                return String(localized: "Couldn't configure the camera input.")
            case .cannotAddOutput:
                return String(localized: "Couldn't configure the camera output.")
            case .captureFailed(let underlying):
                return String(localized: "Capture failed: \(underlying.localizedDescription)")
            case .sessionInterrupted:
                return String(localized: "Camera was interrupted. Reopen the scanner to continue.")
            case .sessionRuntimeError(let underlying):
                return String(localized: "Camera stopped unexpectedly: \(underlying.localizedDescription)")
            }
        }
}

final class CameraSessionManager: NSObject, ObservableObject {

    // MARK: - Published state 
    @Published private(set) var isSessionRunning = false
    @Published private(set) var error: CameraError?
    @Published var isTorchOn = false {
        didSet { setTorch(isTorchOn) }
    }

    let session = AVCaptureSession()

    // MARK: - Private
    private let sessionQueue = DispatchQueue(label: "com.documentreader.scanner.sessionQueue")
    private let photoOutput = AVCapturePhotoOutput()
    private var videoDevice: AVCaptureDevice?
    private var pendingProcessor: PhotoCaptureProcessor?

    // MARK: - Lifecycle
    override init() {
        super.init()
        NotificationCenter.default.addObserver(
            self, selector: #selector(handleRuntimeError(_:)),
            name: AVCaptureSession.runtimeErrorNotification, object: session
        )
        NotificationCenter.default.addObserver(
            self, selector: #selector(handleInterruption(_:)),
            name: AVCaptureSession.wasInterruptedNotification, object: session
        )
        NotificationCenter.default.addObserver(
            self, selector: #selector(handleInterruptionEnded(_:)),
            name: AVCaptureSession.interruptionEndedNotification, object: session
        )
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
        let session = session
        sessionQueue.async { if session.isRunning { session.stopRunning() } }
    }

    // MARK: - Public API
    /// Requests camera permission if needed, configures the session, and starts it.
    func start() {
        CameraPermissionManager.requestAccess { [weak self] granted in
            guard let self else { return }
            self.sessionQueue.async {
                if granted {
                    self.configureAndStartSession()
                } else {
                    let status = AVCaptureDevice.authorizationStatus(for: .video)
                    self.publish(error: status == .restricted ? .authorizationRestricted : .authorizationDenied)
                }
            }
        }
    }

    /// Stops the session. Call from `onDisappear` of the hosting view.
    func stopSession() {
        sessionQueue.async { [weak self] in
            guard let self, self.session.isRunning else { return }
            self.session.stopRunning()
            DispatchQueue.main.async { self.isSessionRunning = false }
        }
    }

    /// Captures a single still photo. `completion` is always called on the main thread.
    func capturePhoto(completion: @escaping @Sendable (Result<UIImage, CameraError>) -> Void) {
        sessionQueue.async { [weak self] in
            guard let self, self.session.isRunning else {
                DispatchQueue.main.async { completion(.failure(.deviceUnavailable)) }
                return
            }

            let processor = PhotoCaptureProcessor { [weak self] result in
                self?.sessionQueue.async { self?.pendingProcessor = nil }
                completion(result)
            }
            self.pendingProcessor = processor

            let settings = AVCapturePhotoSettings()
            settings.flashMode = .off
            self.photoOutput.capturePhoto(with: settings, delegate: processor)
        }
    }

    // MARK: - Private setup
    private func configureAndStartSession() {
        guard !session.isRunning else {
            publish(running: true)
            return
        }

        session.beginConfiguration()
        session.sessionPreset = .photo

        guard let device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .back) else {
            session.commitConfiguration()
            publish(error: .deviceUnavailable)
            return
        }
        videoDevice = device

        let input: AVCaptureDeviceInput
        do {
            input = try AVCaptureDeviceInput(device: device)
        } catch {
            session.commitConfiguration()
            publish(error: .captureFailed(error))
            return
        }

        guard session.canAddInput(input) else {
            session.commitConfiguration()
            publish(error: .cannotAddInput)
            return
        }
        session.addInput(input)

        guard session.canAddOutput(photoOutput) else {
            session.removeInput(input)
            session.commitConfiguration()
            publish(error: .cannotAddOutput)
            return
        }
        session.addOutput(photoOutput)

        session.commitConfiguration()
        session.startRunning()
        publish(running: session.isRunning)
    }

    private func setTorch(_ on: Bool) {
        sessionQueue.async { [weak self] in
            guard let self, let device = self.videoDevice, device.hasTorch else { return }
            do {
                try device.lockForConfiguration()
                device.torchMode = on ? .on : .off
                device.unlockForConfiguration()
            } catch {
            }
        }
    }

    private func publish(running: Bool) {
        DispatchQueue.main.async { [weak self] in
            self?.isSessionRunning = running
            self?.error = nil
        }
    }

    private func publish(error: CameraError) {
        DispatchQueue.main.async { [weak self] in
            self?.error = error
            self?.isSessionRunning = false
        }
    }

    // MARK: - Session notifications
    @objc private func handleRuntimeError(_ notification: Notification) {
        let underlying = (notification.userInfo?[AVCaptureSessionErrorKey] as? AVError)
        publish(error: .sessionRuntimeError(underlying ?? NSError(domain: "CameraSessionManager", code: -1)))

        // Media services resets are recoverable — try to bring the session back.
        sessionQueue.async { [weak self] in
            guard let self else { return }
            if (underlying as NSError?)?.code == AVError.mediaServicesWereReset.rawValue {
                self.configureAndStartSession()
            }
        }
    }

    @objc private func handleInterruption(_ notification: Notification) {
        publish(error: .sessionInterrupted)
    }

    @objc private func handleInterruptionEnded(_ notification: Notification) {
        sessionQueue.async { [weak self] in
            guard let self, self.session.isRunning else { return }
            self.publish(running: true)
        }
    }
}

nonisolated final class PhotoCaptureProcessor: NSObject, AVCapturePhotoCaptureDelegate, @unchecked Sendable {
    private let completion: @Sendable (Result<UIImage, CameraError>) -> Void

    init(completion: @escaping @Sendable (Result<UIImage, CameraError>) -> Void) {
        self.completion = completion
        super.init()
    }

    func photoOutput(
        _ output: AVCapturePhotoOutput,
        didFinishProcessingPhoto photo: AVCapturePhoto,
        error: Error?
    ) {
        if let error {
            DispatchQueue.main.async { self.completion(.failure(.captureFailed(error))) }
            return
        }

        guard let data = photo.fileDataRepresentation(),
              let image = UIImage(data: data) else {
            DispatchQueue.main.async { self.completion(.failure(.deviceUnavailable)) }
            return
        }

        DispatchQueue.main.async { self.completion(.success(image)) }
    }
}
