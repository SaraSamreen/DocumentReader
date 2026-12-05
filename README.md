# DocumentReader

**A focused iOS workspace for the documents you need every day.**

DocumentReader brings document browsing, scanning, and recognition together in a SwiftUI app. Choose a folder, find files quickly, preview common formats, and turn physical pages or recognized text into PDFs—all from one place.

## A look at the app

The iOS app was inspired by an existing Android version. The images below come from the Android app and are provided as a visual reference; the iOS interface may differ. The showcase is an AI-enhanced illustration based on the original screenshots.

![Illustrative Android app showcase showing the home screen and menu](docs/screenshots/android-showcase.png)

<details>
<summary>View the original Android screenshots</summary>
<br>
<img src="docs/screenshots/android-home.jpg" alt="Android app home screen with document categories" width="300"> <img src="docs/screenshots/android-menu.jpg" alt="Android app navigation menu" width="300">
</details>

## Features

- **Browse and search:** Explore documents in a selected folder, search by name, and filter by category.
- **Preview common formats:** Open PDF, Word, Excel, PowerPoint, and plain-text files using PDFKit and Quick Look where appropriate.
- **Keep favorites close:** Mark documents as favorites for quick access.
- **Scan documents:** Capture pages with the device camera and save them as a PDF.
- **Recognize text and codes:** Use Vision to recognize text or read barcode and QR content, then save the result as a PDF.
- **Make it yours:** Choose from ten app languages, including right-to-left layouts for supported languages.
- **Get started smoothly:** A guided onboarding experience introduces the app on first launch.

## Built with

| Technology | Role |
| --- | --- |
| Swift and SwiftUI | App interface and feature implementation |
| Combine | Observable view-model state |
| Vision and VisionKit | Text and barcode recognition, document scanning |
| AVFoundation | Camera capture |
| PDFKit and Quick Look | Document previews |
| Swift Package Manager | Dependency management |
| IQKeyboardManager | Keyboard handling |

## Getting started

### Requirements

- A Mac with Xcode and an iOS SDK that supports the project's **iOS 26.4** deployment target.
- An iOS simulator or device running iOS 26.4 or later. A supported physical device is needed to test camera scanning.
- An Apple development team configured in Xcode if you want to run the app on a physical device.

### Run the app

1. Clone this repository or download it from GitHub.
2. Open `DocumentReader.xcodeproj` in Xcode.
3. Allow Xcode to resolve the Swift packages. The checked-in `Package.resolved` records the dependency versions.
4. Select the **DocumentReader** scheme and an available simulator or device.
5. For a physical device, choose your own team under **Signing & Capabilities** and adjust the bundle identifier if needed.
6. Build and run. Choose a folder in the app to browse files and save scans; grant camera access when prompted to use scanning features.

## Project structure

```text
DocumentReader/
├── App/             # App entry point and navigation
├── Core/            # Permissions, persistence, extensions, and constants
├── DesignSystem/    # Reusable interface components
├── Features/        # Home, onboarding, scanner, preview, and more
├── Models/          # Shared app models
└── Resources/       # Assets, fonts, and localization resources
```

## Project notes

- The project currently stores the selected folder's access information and app preferences locally.
- Camera and document-scanning availability depends on the device. Scans are saved to the selected folder.
- The privacy policy, App Store developer page, and share links in `DocumentReader/Core/Constants/AppLinks.swift` are placeholders and should be replaced before release.
- This repository was restored from a project archive; its earlier Git history is not included. A successful build on a Mac has not yet been verified for this copy.
