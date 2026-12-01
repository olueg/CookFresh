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
    @Environment(AppData.self) private var appData
    @State private var preferredColumn: NavigationSplitViewColumn = .detail
    // Dummy var
    @State private var search: String = ""

    var body: some View {
        @Bindable var appData = appData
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
            NavigationStack( path: $appData.path) {
                NavigationOptions.recipes.viewForPage()
            }
            .navigationDestination(for: Recipe.self) { recipe in
                RecipeDetailView(recipe: recipe)
            }
            
        }
        .inspector(isPresented: $appData.isPresented) {
            if appData.recipeSession != nil {
                ChatView()
                    .inspectorColumnWidth(min: 200, ideal: 400, max: 700)
            } else {
                Text("Keine Session")
            }
        }
        .toolbar {
            ToolbarItem {
                Button("Info", systemImage: "info") {
                    appData.isPresented.toggle()
                }
            }
        }
        // Die globale suche, das System positioniert die Such-Leiste automatisch
        // in den conten views
        .searchable(text: $search, prompt: "Search")

        .toolbar {

            
            ToolbarItem {
                Button("Add", systemImage: "plus") {
                    let recipe = Recipe(title: "New Recipe", category: RecipeCategory.soup, tags: ["Suppe"], prepTimeMinutes: 55)
                    modelContext.insert(recipe)
                    do {
                        try modelContext.save()
                    } catch {
                        print("Speichern fehlgeschlagen: \(error)")
                    }
                }
            }
        }
        
    }
}

#Preview {
    CookFreshsSplitView()
}
