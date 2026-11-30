# 📝 CookFresh – Chat-Session-Architektur

## Ansatz: Hybride Sessions

- **1 generelle Session** für allgemeine Fragen („Was koche ich heute?“, „Einkaufsliste erstellen“).
- **1 Session pro Rezept**, automatisch erstellt beim ersten Chat im Rezept-Detail.

## Datenmodell

- `ChatSession` hat `title`, `createdAt` und `messages`.
- Optional: `recipeID: UUID?` hinzufügen, um eine Session einem Rezept zuzuordnen.
- Beim Öffnen eines Rezepts: zugehörige Session laden oder neue erstellen.

## UI-Verhalten

- **Sidebar**: Alle Sessions (Allgemein + Rezept-Sessions), gruppiert oder mit Icon (🍳 Rezept, 💬 Allgemein).
- **Rezept-Detail**: Button „Frage zum Rezept“ → öffnet/erstellt die Rezept-Session und wechselt zum Chat.
- **Kontext-Chip** im Chat: Zeigt „Du fragst zu: Lasagne“.

## Offene Fragen

1. **Session-Titel:** Automatisch aus der ersten Frage oder aus dem Rezeptnamen?
2. **Löschen:** Cascade-Delete bei Rezept-Löschung?
3. **Session-Wechsel:** Automatisch beim Öffnen eines Rezepts oder nur per Button?

## Leitlinien für AI-Coding-Agents

- Sessions werden in SwiftData persistiert (`ChatSession`, `ChatMessage`).
- `KitchenBrain` nutzt die aktive Session als Kontext.
- `appliedMemories` als Badges in `MessageBubble` anzeigen.
- Transparenz: Nutzer sieht, welche Regeln angewendet wurden.
