# MaaltijdBoek

iOS-app (SwiftUI, SwiftData) voor het eindopdracht van MBDI. Zoek gerechten via
[TheMealDB](https://www.themealdb.com/api.php), bewaar favorieten en voeg een eigen notitie en beoordeling toe.

## Starten
1. Open `MaaltijdBoek.xcodeproj` in Xcode 16 of hoger.
2. Kies een iPhone- of iPad-simulator (iOS 18+) en druk op Run.
3. Er is geen API-key nodig; internetverbinding is wel vereist.

## Functionaliteit
- **Gerechten:** lijst met zoekfunctie (data van het web, async/await), detailscherm met instructies.
- **Favorieten:** lokaal opgeslagen met SwiftData. Toevoegen (Create), bekijken (Read),
  notitie en sterren aanpassen (Update), verwijderen (Delete).

## Structuur
- `Models/` API-model (`Meal`) en SwiftData-model (`Favoriet`)
- `Services/` netwerklaag
- `ViewModels/` `@MainActor` viewmodel
- `Views/` SwiftUI-schermen
