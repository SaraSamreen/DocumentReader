//
//  AppHeaderView.swift
//  DocumentReader
//
//  Created by Mac on 10/07/2026.

//  Header for the Home screen: menu, title, globe, folder icon,
//  and search bar, sitting on the shared gradient background.
import SwiftUI

struct AppHeaderView: View {
    @Binding var searchText: String
    var onMenuTap: () -> Void
    var onGlobeTap: () -> Void
    var onFolderTap: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Button(action: onMenuTap) {
                    Image(systemName: "line.3.horizontal")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 18, height: 14)
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                        .background(Color.white.opacity(0.15))
                        .cornerRadius(10)
                }
                .accessibilityLabel("Menu")
                
                Text("Document Reader")
                    .font(.poppins(size: 18, weight: .bold))
                    .foregroundColor(.white)
                
                Spacer()
                
                Button(action: onGlobeTap) {
                    Image(systemName: "globe")
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                        .background(Color.white.opacity(0.15))
                        .cornerRadius(10)
                }
                .accessibilityLabel("Change Language")
                
                Button(action: onFolderTap) {
                    Image(systemName: "folder.fill")
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                        .background(Color(hex: "FF9920"))
                        .cornerRadius(10)
                }
                .accessibilityLabel("Import Folder")
            }
            
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.white.opacity(0.8))
                    .frame(width: 17, height: 17)
                
                TextField("", text: $searchText, prompt: Text("Search documents...")
                    .foregroundColor(.white.opacity(0.55)))
                .font(.poppins(size: 13.5, weight: .regular))
                    .foregroundColor(.white)
                
                Spacer()
                
                if !searchText.isEmpty {
                    Button(action: { searchText = "" }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                            .frame(width: 28, height: 28)
                            .background(Color.white.opacity(0.20))
                            .cornerRadius(8)
                    }
                    .accessibilityLabel("Clear Search")
                    
                } else {
                    Image(systemName: "line.3.horizontal.decrease")
                        .foregroundColor(.white)
                        .frame(width: 28, height: 28)
                        .background(Color.white.opacity(0.20))
                        .cornerRadius(8)
                        .accessibilityHidden(true)
                }
            }
            
            .padding(12)
            .background(Color.white.opacity(0.15))
            .cornerRadius(14)
            }
        
            .padding(20)
            .background(alignment: .top) {
                GradientHeaderBackground()
                    .ignoresSafeArea(edges: .top)
            }
            }
   }

#Preview {
    AppHeaderView(searchText: .constant(""), onMenuTap: {}, onGlobeTap: {}, onFolderTap: {})
}
