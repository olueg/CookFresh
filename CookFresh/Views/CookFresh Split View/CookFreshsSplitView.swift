//
//  CookFreshsSplitView.swift
//  CookFresh
//
//  Created by Olaf Lueg on 24.11.26.
//
//  Copyright © 2026 Olaf Lueg. All rights reserved.
//  Licensed under the MIT License.

import SwiftUI
import SwiftData

struct CookFreshsSplitView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(AppStore.self) private var appStore
    
    
    @State private var preferredColumn: NavigationSplitViewColumn = .detail
    // Dummy var
    @State private var search: String = ""

    var body: some View {
        @Bindable var appStore = appStore
        NavigationSplitView( preferredCompactColumn: $preferredColumn) {
            List {
                Section {
                    ForEach(NavigationOptions.mainPages) { page in
                        NavigationLink(value: page) {
                            Label(page.name, systemImage: page.symbolName)
                        }
                    }
                }
            }
            .navigationDestination(for: NavigationOptions.self) { page in
                NavigationStack {
                    page.viewForPage()
                }
            }

            
        } detail: {
            NavigationStack( path: $appStore.path) {
                NavigationOptions.recipes.viewForPage()
            }
            .navigationDestination(for: Dummy.self) { dummy in
                DummyDetailView(dummy: dummy)
            }
            
        }
        .inspector(isPresented: $appStore.isPresented) {
          
                EmptyView()
                    .inspectorColumnWidth(min: 200, ideal: 400, max: 700)
     
        }
        .toolbar {
            ToolbarItem {
                Button("Info", systemImage: "info") {
                    appStore.isPresented.toggle()
                }
            }
        }
        // Die globale suche, das System positioniert die Such-Leiste automatisch
        // in den conten views
        .searchable(text: $search, prompt: "Search")

        
    }
}

#Preview {
    CookFreshsSplitView()
}
