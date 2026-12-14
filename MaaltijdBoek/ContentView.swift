import SwiftUI
import SwiftData

struct ContentView: View {
    var body: some View {
        TabView {
            MealListView()
                .tabItem { Label("Gerechten", systemImage: "fork.knife") }
            FavorietenView()
                .tabItem { Label("Favorieten", systemImage: "heart.fill") }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Favoriet.self, inMemory: true)
}
