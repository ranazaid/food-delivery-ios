import Foundation

@MainActor
final class HomeViewModel: ObservableObject {

    @Published var searchText = ""
    @Published var selectedCuisine: Cuisine?

    let restaurants = MockDataService.restaurants

    /// Applies the cuisine chip first, then a search across restaurant names,
    /// areas and dish names — so "biryani" also surfaces restaurants that
    /// merely sell one.
    var filteredRestaurants: [Restaurant] {
        var result = restaurants

        if let cuisine = selectedCuisine {
            result = result.filter { $0.cuisine == cuisine }
        }

        let query = searchText.trimmingCharacters(in: .whitespaces).lowercased()
        guard !query.isEmpty else { return result }

        return result.filter { restaurant in
            restaurant.name.lowercased().contains(query)
                || restaurant.area.lowercased().contains(query)
                || restaurant.menu.contains { section in
                    section.items.contains { $0.name.lowercased().contains(query) }
                }
        }
    }

    func toggleCuisine(_ cuisine: Cuisine) {
        selectedCuisine = selectedCuisine == cuisine ? nil : cuisine
    }
}
