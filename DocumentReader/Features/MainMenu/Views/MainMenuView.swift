//
//  MainMenuView.swift
//  DocumentReader
//
//  Created by Mac on 16/07/2026.
//

//
//  MainMenuView.swift
//  DocumentReader
//
//  Created by Mac on 16/07/2026.
//

import SwiftUI
import StoreKit

struct MainMenuView: View {
    @StateObject private var viewModel = MainMenuViewModel()
    @State private var selectedType: MainMenuItemType?
    let onDismiss: () -> Void
    
    init(
        selectedType: MainMenuItemType?,
        onDismiss: @escaping () -> Void
    ) {
        _selectedType = State(initialValue: selectedType)
        self.onDismiss = onDismiss
    }
    
    @Environment(\.requestReview) private var requestReview
    @State private var showShareSheet = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            
            //Header
            MainMenuHeaderView()
            
            // Menu list
            VStack(alignment: .leading, spacing: 4) {
                Text("MAIN MENU")
                    .font(.poppins(size: 10, weight: .bold))
                    .foregroundColor(Color(hex: "9CA3AF"))
                    .padding(.horizontal, 12)
                    .padding(.top, 20)
                    .padding(.bottom, 8)
                
                ForEach(viewModel.items) { item in
                    MainMenuRowView(
                        item: item,
                        isSelected: item.type == selectedType,
                        onTap: {
                            selectedType = item.type
                            viewModel.handleTap(on: item)
                            switch item.type {
                            case .shareApp:
                                showShareSheet = true
                                return
                            case .rateUs:
                                requestReview()
                            default:
                                break
                            }
                            onDismiss()
                        }
                    )
                }
                .padding(.horizontal, 8)
                
                Spacer()
            }
            
            Spacer()
        }
        .frame(width: 300, alignment: .topLeading)
        .frame(maxHeight: .infinity)
        .background(Color.white)
        .ignoresSafeArea()
        .sheet(isPresented: $showShareSheet) {
            if let url = AppLinks.shareAppURL {
                ShareSheet(items: [url])
            }
        }
    }
}

#Preview {
    MainMenuView(selectedType: nil, onDismiss: {})
}
