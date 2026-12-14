import SwiftUI
import SwiftData

struct FavorietDetailView: View {
    @Bindable var favoriet: Favoriet   // wijzigingen worden automatisch bewaard (Update)

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Form {
            Section {
                AsyncImage(url: favoriet.thumbnailURL) { image in
                    image.resizable().scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(maxHeight: 220)
                .frame(maxWidth: .infinity)

                LabeledContent("Categorie", value: favoriet.categorie ?? "-")
                LabeledContent("Regio", value: favoriet.regio ?? "-")
            }

            Section("Beoordeling") {
                Stepper("Sterren: \(favoriet.beoordeling) / 5", value: $favoriet.beoordeling, in: 0...5)
            }

            Section("Mijn notitie") {
                TextEditor(text: $favoriet.notitie)
                    .frame(minHeight: 120)
            }

            if let instructies = favoriet.instructies {
                Section("Instructies") {
                    Text(instructies)
                }
            }

            Section {
                Button("Verwijder favoriet", role: .destructive) {
                    modelContext.delete(favoriet)
                    dismiss()
                }
            }
        }
        .navigationTitle(favoriet.naam)
    }
}
