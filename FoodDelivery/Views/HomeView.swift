import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    cuisineChips
                    restaurantList
                }
                .padding(.vertical, 8)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Khana Time")
            .searchable(text: $viewModel.searchText,
                        prompt: "Restaurant, area or dish…")
        }
    }

    // MARK: - Cuisine chips

    private var cuisineChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(Cuisine.allCases) { cuisine in
                    CuisineChip(cuisine: cuisine,
                                isSelected: viewModel.selectedCuisine == cuisine) {
                        withAnimation(.easeInOut(duration: 0.2)) { viewModel.toggleCuisine(cuisine) }
                    }
                }
            }
            .padding(.horizontal)
        }
    }

    // MARK: - Restaurants

    @ViewBuilder
    private var restaurantList: some View {
        if viewModel.filteredRestaurants.isEmpty {
            ContentUnavailableCompatView(
                title: "No restaurants found",
                message: "Try a different search or clear the cuisine filter.")
                .padding(.top, 60)
        } else {
            LazyVStack(spacing: 14) {
                ForEach(viewModel.filteredRestaurants) { restaurant in
                    NavigationLink {
                        RestaurantDetailView(restaurant: restaurant)
                    } label: {
                        RestaurantCard(restaurant: restaurant)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
        }
    }
}

// MARK: - Chip

private struct CuisineChip: View {
    let cuisine: Cuisine
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 5) {
                Text(cuisine.emoji)
                Text(cuisine.rawValue)
                    .font(.subheadline.weight(.medium))
            }
            .padding(.horizontal, 13)
            .padding(.vertical, 8)
            .background(isSelected ? Color.orange : Color(.secondarySystemGroupedBackground),
                        in: Capsule())
            .foregroundStyle(isSelected ? .white : .primary)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Card

private struct RestaurantCard: View {
    let restaurant: Restaurant

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack {
                LinearGradient(colors: [restaurant.accentColor.opacity(0.85),
                                        restaurant.accentColor.opacity(0.45)],
                               startPoint: .topLeading, endPoint: .bottomTrailing)
                Text(restaurant.cuisine.emoji)
                    .font(.system(size: 56))
            }
            .frame(height: 120)

            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(restaurant.name)
                        .font(.headline)
                    Spacer()
                    ratingBadge
                }

                Text("\(restaurant.cuisine.rawValue) · \(restaurant.area)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack(spacing: 14) {
                    Label(restaurant.etaText, systemImage: "clock")
                    Label("\(restaurant.deliveryFee.pkr) delivery", systemImage: "bicycle")
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }
            .padding(12)
        }
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var ratingBadge: some View {
        HStack(spacing: 3) {
            Image(systemName: "star.fill")
                .font(.caption2)
            Text(restaurant.rating, format: .number.precision(.fractionLength(1)))
                .font(.caption.weight(.semibold))
            Text("(\(restaurant.ratingCount))")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .foregroundStyle(.orange)
    }
}

// MARK: - Empty state (iOS 16-friendly)

struct ContentUnavailableCompatView: View {
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .font(.largeTitle)
                .foregroundStyle(.secondary)
            Text(title).font(.headline)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding()
    }
}
