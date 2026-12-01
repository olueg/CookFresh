# 🧠 CookFresh – Recipe-Agent-Struktur

Dieses Dokument skizziert, wie CookFresh von einem reinen Chat-Assistenten zu einem **Rezept-Building-Agenten** weiterentwickelt wird. Der Nutzer stellt Fragen im Chat, und die KI baut das Rezept strukturiert auf – live sichtbar im Detail-View.

---

## 1. Rollenverteilung

| Komponente | Aufgabe |
|---|---|
| `ChatView` | Eingabe, Antworten, Kontext-Chip |
| `KitchenBrain` | Router: lokal vs. Gemini, baut Prompt mit Kontext |
| `Recipe` (SwiftData) | Source of Truth für Titel, Kategorie, Zutaten, Schritte |
| Agent-DTO (`RecipePatch`) | Strukturierte Antwort der KI |
| `RecipeDetailView` | Zeigt das Rezept live (MarkdownUI) |

---

## 2. Datenmodell-Erweiterung (konzeptionell)

Das `Recipe`-Modell erhält Felder für:
- `ingredients: [Ingredient]` (Menge, Einheit, Name)
- `steps: [String]` (Zubereitungsschritte)
- `notes: String?` (z. B. „Zucker -20 %“)
- `imageName: String?` (später: dynamisches Bild)

`Ingredient` ist ein kleines `Codable`-Struct (kein SwiftData-Model nötig, als JSON im Recipe speicherbar).

---

## 3. Agent-DTO (`RecipePatch`)

Ein `Codable`/`Generable`-Typ, den die KI zurückgibt:

- `title: String?`
- `category: RecipeCategory?`
- `tags: [String]?`
- `prepTimeMinutes: Int?`
- `ingredients: [Ingredient]?`
- `steps: [String]?`
- `explanation: String` – was wurde warum geändert
- `appliedMemories: [String]` – welche Regeln galten

**Wichtig:** optionale Felder – der Agent ändert nur, was gefragt wurde (inkrementell).

---

## 4. Ablauf (Sequence)

1. Nutzer tippt Frage in `ChatView`.
2. `KitchenBrain` baut Kontext: aktuelles Rezept (Titel, Zutaten, Schritte), `MemoryEntry`-Fakten, letzte Chat-Nachrichten.
3. Die KI gibt einen `RecipePatch` zurück (strukturiert).
4. Die App wendet den Patch auf das SwiftData-`Recipe` an → `modelContext.save()`.
5. `ChatView` zeigt `explanation` + `appliedMemories`-Badges.
6. `RecipeDetailView` rendert das aktualisierte Rezept.

---

## 5. UI-Details

- **Kontext-Chip** im Chat: „Du bearbeitest: <Rezept-Titel>“
- **Änderungs-Toast**: „Rezept aktualisiert: 2 Zutaten, 1 Schritt“ (mit Undo)
- **Diff-Anzeige**: Optional, geänderte Felder farbig markieren
- **Toolbar-Button** für Chat/Inspector

---

## 6. Offene Punkte

- **Undo**: SwiftData-Undo-Manager oder Patch-Historie?
- **Konflikte**: Gleichzeitige manuelle Bearbeitung durch den Nutzer.
- **Bilder**: Soll der Agent ein Bild generieren/vorschlagen (Gemini Vision)?
- **Sprache**: Später Sprachsteuerung für „hands-free“ in der Küche.

---

*Erstellt als Basis für die Recipe-Agent-Implementierung.*
