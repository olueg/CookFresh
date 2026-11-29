//
//  CookFreshApp.swift
//  CookFresh
//
//  Created by Olaf Lueg on 06.11.26.
//

import SwiftUI
import SwiftData

@main
struct CookFreshApp: App {
    @State private var appData = AppData()
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            ChatMessage.self, ChatSession.self, GeminiServiceModel.self, MemoryEntry.self, Recipe.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            CookFreshsSplitView()
                .environment(appData)
        }
        .modelContainer(sharedModelContainer)
        .commands {
             SidebarCommands()
         }
        Settings{
            SettingsView()
                .background(.ultraThinMaterial) // Das gibt dir den "Apple-Look" für das ganze Fenster
        }
    }
}
