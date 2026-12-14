import Foundation

/// Antwoord van TheMealDB: `meals` is `null` als er niets gevonden is.
struct MealResponse: Codable, Sendable {
    let meals: [Meal]?
}

/// Een gerecht zoals het van de webservice komt.
struct Meal: Codable, Identifiable, Hashable, Sendable {
    let idMeal: String
    let strMeal: String
    let strCategory: String?
    let strArea: String?
    let strInstructions: String?
    let strMealThumb: String?

    var id: String { idMeal }

    var thumbnailURL: URL? {
        guard let strMealThumb else { return nil }
        return URL(string: strMealThumb)
    }
}
