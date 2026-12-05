//
//  CameraPermissionManager.swift
//  DocumentReader
//
//  Created by Mac on 24/07/2026.
//

//  Checks and requests camera permission ahead of presenting any camera-based screen (CamScanner, Text to PDF).
import AVFoundation

enum CameraPermissionManager {
    enum Status {
        case authorized
        case notDetermined
        case denied
    }

    static var status: Status {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            return .authorized
        case .notDetermined:
            return .notDetermined
        case .denied, .restricted:
            return .denied
        @unknown default:
            return .denied
        }
    }

    static func requestAccess(completion: @escaping (Bool) -> Void) {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            completion(true)
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { granted in
                DispatchQueue.main.async { completion(granted) }
            }
        case .denied, .restricted:
            completion(false)
        @unknown default:
            completion(false)
        }
    }
}
