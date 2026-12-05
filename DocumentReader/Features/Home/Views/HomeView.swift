//
//  HomeView.swift
//  DocumentReader
//
//  Created by Mac on 10/07/2026.
//

import SwiftUI
import UniformTypeIdentifiers

@MainActor
struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @State private var showMainMenu = false
    @State private var showLanguageSelection = false
    @State private var showStoragePermission = false
    @State private var showPermissionGranted = false
    @State private var navigationPath = NavigationPath()
    @State private var showFolderPicker = false
    @State private var selectedFileForPreview: DocumentFile?
    @State private var activeScanner: ScanSource?
    @State private var pendingScanAfterFolderPick = false
    @State private var pendingScanSource: ScanSource?
    @State private var showCameraPermissionDenied = false
    @State private var permissionGrantedToken = UUID()

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        NavigationStack(path: $navigationPath) {
            ZStack {
                VStack(spacing: 0) {

                    //Header
                    AppHeaderView(
                        searchText: $viewModel.searchText,
                        onMenuTap: { showMainMenu = true },
                        onGlobeTap: { showLanguageSelection = true },
                        onFolderTap: {
                            if FilePermissionStatus.hasGranted {
                                showFolderPicker = true
                            } else {
                                showPermissionIfNeeded()
                            }
                        }
                    )

                    // Displays all document categories in a grid.
                    ScrollView {
                        VStack(alignment: .leading, spacing: 16) {
                            HStack {
                                Text("File Types")
                                    .font(.poppins(size: 18, weight: .bold))
                                    .foregroundColor(Color(hex: "0F0A2C"))
                                Spacer()
                            }

                            LazyVGrid(columns: columns, spacing: 12) {
                                ForEach(viewModel.categories) { category in
                                    FileTypeCardView(
                                        category: category,
                                        fileCount: viewModel.count(for: category.type),
                                        isSelected: viewModel.selectedCategory == category.type
                                    )
                                    .onTapGesture {
                                        if category.type == .camScanner {
                                            handleScannerTap(source: .camScanner)
                                            return
                                        }
                                        if category.type == .textToPDF {
                                            handleScannerTap(source: .textToPDF)
                                            return
                                        }
                                        if showPermissionIfNeeded() { return }
                                        viewModel.selectCategory(category.type)
                                    }
                                    .accessibilityAddTraits(.isButton)
                                }
                            }

                            // Displays the filtered document list.
                            HStack {
                                Text(viewModel.sectionTitle)
                                    .font(.poppins(size: 14, weight: .bold))
                                    .foregroundColor(Color(hex: "0F0A2C"))
                                Spacer()
                                if !viewModel.filteredFiles.isEmpty {
                                    Button(action: { navigationPath.append(viewModel.selectedCategory) }) {
                                        Text("See All")
                                            .font(.poppins(size: 14, weight: .semibold))
                                            .foregroundColor(Color(hex: "4F46E5"))
                                    }
                                }
                            }

                            if viewModel.filteredFiles.isEmpty {
                                EmptyStateView()
                            } else {
                                LazyVStack(spacing: 12) {
                                    ForEach(viewModel.filteredFiles) { file in
                                        FileRowView(
                                            file: file,
                                            onFavoriteTap: { viewModel.toggleFavorite(file) },
                                            onRowTap: { selectedFileForPreview = file },
                                            onDelete: { viewModel.deleteFile(file) }
                                        )
                                    }
                                }
                            }
                        }
                        .padding(16)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(hex: "4F46E5").opacity(0.08))

                .onAppear {
                    viewModel.loadPersistedFolderIfAvailable()
                    _ = showPermissionIfNeeded()
                }
            }
            .navigationDestination(for: FileType.self) { category in
                SeeAllFilesView(initialCategory: category, homeViewModel: viewModel)
                    .environment(\.locale, Locale(identifier: LanguagePreference.current))
                    .environment(\.layoutDirection, Locale.layoutDirection(for: LanguagePreference.current))
                    .navigationBarBackButtonHidden(true)
            }
            .navigationBarHidden(true)
            .toolbar(.hidden, for: .navigationBar)
        }

        .overlaySheet(isPresented: $showStoragePermission) {
            StoragePermissionSheet(
                onGrantTap: {
                    showStoragePermission = false
                    showFolderPicker = true
                },
                onNotNowTap: {
                    showStoragePermission = false
                    pendingScanAfterFolderPick = false
                    pendingScanSource = nil
                }
            )
            .frame(width: 350, height: 512.63)
        }

        .overlaySheet(isPresented: $showPermissionGranted, dismissOnTapOutside: false) {
            PermissionGrantedSheet()
        }

        .overlaySheet(isPresented: $showMainMenu, contentTransition: .move(edge: .leading)) {
                    HStack {
                        MainMenuView(
                            selectedType: nil,
                            onDismiss: { showMainMenu = false }
                        )
                        Spacer()
                    }
                }

        .overlaySheet(isPresented: $showCameraPermissionDenied) {
            CameraPermissionDeniedSheet(
                onOpenSettings: {
                    showCameraPermissionDenied = false
                    if let url = URL(string: UIApplication.openSettingsURLString) {
                        UIApplication.shared.open(url)
                    }
                },
                onNotNowTap: {
                    showCameraPermissionDenied = false
                }
            )
            .frame(width: 350, height: 320)
        }

        .appShell(
            showLanguageSelection: $showLanguageSelection,
            selectedFileForPreview: $selectedFileForPreview,
            selectedLanguageCode: LanguagePreference.current,
            onFavoriteTap: { file in viewModel.toggleFavorite(file) }
        )

        .fullScreenCover(item: $activeScanner) { source in
            Group {
                switch source {
                case .camScanner:
                    if DocumentScannerView.isSupported {
                        DocumentScannerView(
                            onFinish: { pages in
                                finishScan(pages: pages)
                            },
                            onCancel: {
                                activeScanner = nil
                            },
                            onError: { _ in
                                activeScanner = nil
                            }
                        )
                        .ignoresSafeArea()
                    } else {
                        Color.clear
                            .onAppear { activeScanner = nil }
                    }
                case .textToPDF:
                    ScanTextToPDFView(onFinish: { image, content, mode in
                        finishTextScan(image: image, content: content, mode: mode)
                    })
                }
            }
            .environment(\.locale, Locale(identifier: LanguagePreference.current))
            .environment(\.layoutDirection, Locale.layoutDirection(for: LanguagePreference.current))
        }

        .fileImporter(
            isPresented: $showFolderPicker,
            allowedContentTypes: [.folder],
            allowsMultipleSelection: false

        ) { result in
            switch result {
            case .success(let urls):
                if let folderURL = urls.first {
                    let isFirstTimeGrant = !FilePermissionStatus.hasGranted

                    viewModel.importFiles(from: folderURL)
                    FilePermissionStatus.hasGranted = true

                    if isFirstTimeGrant {
                        let token = UUID()
                        permissionGrantedToken = token
                        showPermissionGranted = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                            if permissionGrantedToken == token {
                                showPermissionGranted = false
                            }
                        }
                    }

                    if pendingScanAfterFolderPick, let source = pendingScanSource {
                        pendingScanAfterFolderPick = false
                        pendingScanSource = nil
                        handleScannerTap(source: source)
                    }
                }
            case .failure(let error):
                pendingScanAfterFolderPick = false
                pendingScanSource = nil
                print("Folder picker failed: \(error)")
                viewModel.fileOperationError = .importFailed(error)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: showStoragePermission)
        .animation(.easeInOut(duration: 0.25), value: showMainMenu)
        
        .alert(
            "Something Went Wrong",
            isPresented: Binding(
                get: { viewModel.fileOperationError != nil },
                set: { isPresented in
                    if !isPresented { viewModel.fileOperationError = nil }
                }
            ),
            presenting: viewModel.fileOperationError
        ) { _ in
            Button("OK", role: .cancel) { }
        } message: { error in
            Text(error.errorDescription ?? "Please try again.")
        }
    }

    @discardableResult
    private func showPermissionIfNeeded() -> Bool {
        if !FilePermissionStatus.hasGranted {
            showStoragePermission = true
            return true
        }
        return false
    }

    private func handleScannerTap(source: ScanSource) {
        guard FilePermissionStatus.hasGranted else {
            pendingScanSource = source
            pendingScanAfterFolderPick = true
            showPermissionIfNeeded()
            return
        }
        if source == .camScanner && !DocumentScannerView.isSupported {
            return
        }

        switch CameraPermissionManager.status {
        case .authorized:
            activeScanner = source
        case .notDetermined:
            CameraPermissionManager.requestAccess { granted in
                if granted {
                    activeScanner = source
                }
            }
        case .denied:
            showCameraPermissionDenied = true
        }
    }

    private func finishScan(pages: [CapturedPage]) {
        activeScanner = nil
        Task {
            guard let savedFile = await viewModel.saveScan(pages: pages, source: .camScanner) else { return }
            selectedFileForPreview = savedFile
        }
    }

    private func finishTextScan(image: UIImage, content: String, mode: ScanTextToPDFMode) {
        activeScanner = nil

        Task {
            let savedFile: DocumentFile?
            switch mode {
            case .text:
                savedFile = await viewModel.saveScan(text: content, source: .textToPDF)
            case .barcode:
                savedFile = await viewModel.saveScan(text: content, source: .textToPDF)
            }

            guard let savedFile else { return }
            selectedFileForPreview = savedFile
        }
    }
}

#Preview {
    HomeView()
}
