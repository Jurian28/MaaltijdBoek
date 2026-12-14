import SwiftUI
import SwiftData

struct FavorietenView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Favoriet.toegevoegdOp, order: .reverse) private var favorieten: [Favoriet]  // Read

    var body: some View {
        NavigationStack {
            Group {
                if favorieten.isEmpty {
                    ContentUnavailableView("Nog geen favorieten",
                                           systemImage: "heart",
                                           description: Text("Open een gerecht en tik op 'Bewaar als favoriet'."))
                } else {
                    List {
                        ForEach(favorieten) { favoriet in
                            NavigationLink(value: favoriet) {
                                HStack(spacing: 12) {
                                    AsyncImage(url: favoriet.thumbnailURL) { image in
                                        image.resizable().scaledToFill()
                                    } placeholder: {
                                        Color.gray.opacity(0.2)
                                    }
                                    .frame(width: 56, height: 56)
                                    .clipShape(RoundedRectangle(cornerRadius: 8))

                                    VStack(alignment: .leading) {
                                        Text(favoriet.naam).font(.headline)
                                        Text(sterren(favoriet.beoordeling))
                                            .font(.subheadline)
                                            .foregroundStyle(.orange)
                                    }
                                }
                            }
                        }
                        .onDelete(perform: verwijder)
                    }
                }
            }
            .navigationTitle("Favorieten")
            .navigationDestination(for: Favoriet.self) { favoriet in
                FavorietDetailView(favoriet: favoriet)
            }
        }
    }

    private func verwijder(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(favorieten[index])
        }
    }

    private func sterren(_ aantal: Int) -> String {
        aantal == 0 ? "Nog niet beoordeeld" : String(repeating: "★", count: aantal) + String(repeating: "☆", count: 5 - aantal)
    }
}
