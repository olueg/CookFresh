//
//  RecipeDetailView.swift
//  CookFresh
//
//  Created by Olaf Lueg on 26.11.26.
//

import SwiftUI
import MarkdownUI
import SwiftData

struct RecipeDetailView: View {
    @Environment(AppData.self) private var appData
    @Environment(\.modelContext) var modelContext
    
    @State private var isPresented: Bool = true
    @State private var recipeSession: ChatSession?
    let recipe: Recipe

    var body: some View {
        ScrollView(.vertical) {
            VStack(alignment: .leading, spacing: Constants.recipeImagePadding) {
                Image(decorative: "cook")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
                    .backgroundExtensionEffect()
            }
            .frame(height: Constants.recipeImageHeight)

            VStack(alignment: .leading) {
                Markdown {
                    """
                    ## Using a Markdown Content Builder
                    Use Markdown strings or an expressive domain-specific language
                    to build the content.
                    """
                    Heading(.level2) {
                        recipe.title
                    }
                    Paragraph {
                        Strong("MarkdownUI")
                        " is a native Markdown renderer for SwiftUI"
                        " compatible with the "
                        InlineLink(
                            "GitHub Flavored Markdown Spec",
                            destination: URL(string: "https://github.github.com/gfm/")!
                        )
                        "."
                    }
                }
            }
        }
        .inspector(isPresented: $isPresented) {
            if let session = recipeSession {
                ChatView(selectedSession: .constant(session))
            } else {
                Text("Keine Session")
            }
        }
        .inspectorColumnWidth(min: 200, ideal: 300, max: 400)
        .toolbar {
            ToolbarItem {
                Button("Info", systemImage: "info") {
                    isPresented.toggle()
                }
            }
        }
        .onAppear {
            recipeSession = session(for: recipe, in: modelContext)
        }
    }
    func session(for recipe: Recipe, in context: ModelContext) -> ChatSession {
        let recipeID = recipe.id
        let descriptor = FetchDescriptor<ChatSession>(
            predicate: #Predicate { $0.recipe?.id == recipeID }
        )
        if let existing = try? context.fetch(descriptor).first {
            return existing
        }
        let newSession = ChatSession(title: recipe.title, createdAt: Date(), recipe: recipe)
        context.insert(newSession)
        try? context.save()
        return newSession
    }
}

#Preview {
    @Previewable @State var appData = AppData()
    let sampleRecipe = Recipe(
        title: "Gänsebraten",
        category: RecipeCategory.mainCourse,
        tags: ["Tasty and quick"],
        prepTimeMinutes: 15
    )
    RecipeDetailView(recipe: sampleRecipe)
        .environment(appData)
}
