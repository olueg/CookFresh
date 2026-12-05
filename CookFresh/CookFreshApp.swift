//
//  CookFreshApp.swift
//  CookFresh
//
//  Created by Olaf Lueg on 05.12.26.
//

import SwiftUI
import SwiftData

@main
struct CookFreshApp: App {
    @State private var appStore = AppStore()
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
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
            ContentView()
                .environment(appStore)
        }
        .modelContainer(sharedModelContainer)
    }
}
