import Foundation
import SwiftData

/// Lokaal opgeslagen favoriet met eigen notitie en beoordeling (SwiftData).
@Model
final class Favoriet {
    @Attribute(.unique) var mealId: String
    var naam: String
    var thumbnail: String?
    var categorie: String?
    var regio: String?
    var instructies: String?
    var notitie: String
    var beoordeling: Int          // 0 = nog niet beoordeeld, 1...5 sterren
    var toegevoegdOp: Date

    init(meal: Meal) {
        self.mealId = meal.idMeal
        self.naam = meal.strMeal
        self.thumbnail = meal.strMealThumb
        self.categorie = meal.strCategory
        self.regio = meal.strArea
        self.instructies = meal.strInstructions
        self.notitie = ""
        self.beoordeling = 0
        self.toegevoegdOp = Date()
    }

    var thumbnailURL: URL? {
        guard let thumbnail else { return nil }
        return URL(string: thumbnail)
    }
}
