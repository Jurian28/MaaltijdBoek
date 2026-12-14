import SwiftUI

struct MealListView: View {
    @State private var viewModel = MealListViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.meals.isEmpty {
                    ProgressView("Laden…")
                } else if let fout = viewModel.foutmelding {
                    ContentUnavailableView {
                        Label("Oeps", systemImage: "wifi.exclamationmark")
                    } description: {
                        Text(fout)
                    } actions: {
                        Button("Opnieuw proberen") { Task { await viewModel.laad() } }
                    }
                } else if viewModel.meals.isEmpty {
                    ContentUnavailableView.search(text: viewModel.zoekterm)
                } else {
                    List(viewModel.meals) { meal in
                        NavigationLink(value: meal) {
                            MealRow(meal: meal)
                        }
                    }
                }
            }
            .navigationTitle("Gerechten")
            .navigationDestination(for: Meal.self) { meal in
                MealDetailView(meal: meal)
            }
            .searchable(text: $viewModel.zoekterm, prompt: "Zoek een gerecht")
            .onSubmit(of: .search) {
                Task { await viewModel.laad() }
            }
            .refreshable { await viewModel.laad() }
            .task {
                if viewModel.meals.isEmpty { await viewModel.laad() }
            }
        }
    }
}

struct MealRow: View {
    let meal: Meal

    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: meal.thumbnailURL) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.2)
            }
            .frame(width: 64, height: 64)
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(meal.strMeal).font(.headline)
                Text([meal.strCategory, meal.strArea].compactMap { $0 }.joined(separator: " • "))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
