import SwiftUI
import SwiftData

struct MealDetailView: View {
    let meal: Meal

    @Environment(\.modelContext) private var modelContext
    @Query private var favorieten: [Favoriet]

    private var bestaandeFavoriet: Favoriet? {
        favorieten.first { $0.mealId == meal.idMeal }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                AsyncImage(url: meal.thumbnailURL) { image in
                    image.resizable().scaledToFit()
                } placeholder: {
                    ProgressView().frame(maxWidth: .infinity, minHeight: 200)
                }
                .frame(maxWidth: 500)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .frame(maxWidth: .infinity)

                Text([meal.strCategory, meal.strArea].compactMap { $0 }.joined(separator: " • "))
                    .foregroundStyle(.secondary)

                Button {
                    toggleFavoriet()
                } label: {
                    Label(bestaandeFavoriet == nil ? "Bewaar als favoriet" : "Verwijder uit favorieten",
                          systemImage: bestaandeFavoriet == nil ? "heart" : "heart.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)

                if let instructies = meal.strInstructions {
                    Text("Instructies").font(.title3).bold()
                    Text(instructies)
                }
            }
            .padding()
        }
        .navigationTitle(meal.strMeal)
    }

    private func toggleFavoriet() {
        if let bestaand = bestaandeFavoriet {
            modelContext.delete(bestaand)          // Delete
        } else {
            modelContext.insert(Favoriet(meal: meal)) // Create
        }
    }
}
