import Foundation

class MealResponse: Codable, Sendable {
    let meals: [Meal]?
}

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
