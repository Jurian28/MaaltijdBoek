import SwiftUI
import SwiftData

@main
struct MaaltijdBoekApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Favoriet.self)
    }
}
