import Foundation
import Observation

@MainActor
@Observable
final class MealListViewModel {
    var meals: [Meal] = []
    var zoekterm = "chicken"
    var isLoading = false
    var foutmelding: String?

    private let service = MealService()

    func laad() async {
        isLoading = true
        foutmelding = nil
        do {
            meals = try await service.zoek(zoekterm)
        } catch {
            meals = []
            foutmelding = "Laden mislukt: \(error.localizedDescription)"
        }
        isLoading = false
    }
}
