# SwiftUI Help – CookFresh

## SwiftData: Preview mit Beispieldaten befüllen

Der `.modelContainer(for:inMemory:)`-Modifier übergibt ein `Result<ModelContainer, Error>`, nicht den Container direkt.

**Richtige Verwendung in Previews:**

```swift
#Preview {
    RecipesView()
        .modelContainer(for: Recipe.self, inMemory: true) { result in
            if case .success(let container) = result {
                for recipe in RecipePreviewData.makeSampleRecipes() {
                    container.mainContext.insert(recipe)
                }
            }
        }
}
```

**In der App (CookFreshApp.init):**

```swift
let context = sharedModelContainer.mainContext
// sharedModelContainer ist ein ModelContainer (kein Result)
```

## SwiftUI Inspector: Breite / Resize

`.inspectorColumnWidth(min:ideal:max:)` muss **innerhalb des Inspector-Content-Closures** stehen – nicht außen auf der `NavigationSplitView`. Nur dann ist der Inspector auf macOS/iPad per Drag veränderbar.

**Richtig:**
```swift
.inspector(isPresented: $showInspector) {
    InspectorPane()
        .inspectorColumnWidth(min: 200, ideal: 300, max: 400)
}
```

**Falsch (Inspector bleibt starr / kollabiert nur beim Ziehen):**
```swift
.inspector(isPresented: $showInspector) {
    InspectorPane()
}
.inspectorColumnWidth(min: 200, ideal: 300, max: 400)   // außen – wirkungslos
```

Weitere Hinweise:
- `min`/`max` sind harte Grenzen; beim Ziehen wird geklemmt, nicht kollabiert.
- Die Breite merkt sich macOS pro Szene automatisch; nur die Sichtbarkeit (Bool) muss selbst persistiert werden (z. B. `@SceneStorage`).
- `min == max` erzeugt einen Drag-Handle ohne Wirkung – stattdessen die Ein-Wert-Form `.inspectorColumnWidth(300)` für feste Breite nutzen.
- Der Inspector wird als 4. Spalte rechts neben der Detail-Spalte behandelt; Modifier auf der Split-View Root anbringen.

## Allgemeine Hinweise

- `RecipePreviewData.makeSampleRecipes()` erzeugt 25 Beispiel-Rezepte (5 pro Kategorie).
- Für Previews immer `inMemory: true` verwenden, um die produktive Datenbank nicht zu beeinflussen.
