//
//  RecipeDetailView.swift
//  CookFresh
//
//  Created by Olaf Lueg on 26.11.26.
//

import SwiftUI
import MarkdownUI

struct RecipeDetailView: View {
    @Environment(AppData.self) private var appData
    @State private var isPresented: Bool = true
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
            // Chat-Inspector (Platzhalter)
        }
        .toolbar {
            ToolbarItem {
                Button("Info", systemImage: "info") {
                    isPresented.toggle()
                }
            }
        }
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
