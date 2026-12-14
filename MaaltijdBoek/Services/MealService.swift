import Foundation

enum MealServiceError: LocalizedError {
    case ongeldigeURL
    case serverFout

    var errorDescription: String? {
        switch self {
        case .ongeldigeURL: return "Ongeldige zoekopdracht."
        case .serverFout: return "De server gaf een onverwacht antwoord."
        }
    }
}

/// Haalt gerechten op bij TheMealDB (asynchroon, buiten de main thread).
struct MealService: Sendable {
    func zoek(_ zoekterm: String) async throws -> [Meal] {
        var components = URLComponents(string: "https://www.themealdb.com/api/json/v1/1/search.php")
        components?.queryItems = [URLQueryItem(name: "s", value: zoekterm)]
        guard let url = components?.url else { throw MealServiceError.ongeldigeURL }

        let (data, response) = try await URLSession.shared.data(from: url)
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw MealServiceError.serverFout
        }
        let decoded = try JSONDecoder().decode(MealResponse.self, from: data)
        return decoded.meals ?? []
    }
}
