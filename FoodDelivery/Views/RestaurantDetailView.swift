import SwiftUI

struct RestaurantDetailView: View {
    let restaurant: Restaurant

    @EnvironmentObject private var cart: CartStore
    @State private var itemToCustomize: MenuItem?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                header
                infoStrip
                menu
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(restaurant.name)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(item: $itemToCustomize) { item in
            ItemCustomizationSheet(restaurant: restaurant, item: item)
                .presentationDetents([.medium, .large])
        }
    }

    // MARK: - Header

    private var header: some View {
        ZStack {
            LinearGradient(colors: [restaurant.accentColor.opacity(0.85),
                                    restaurant.accentColor.opacity(0.45)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
            Text(restaurant.cuisine.emoji)
                .font(.system(size: 72))
        }
        .frame(height: 150)
    }

    private var infoStrip: some View {
        HStack(spacing: 0) {
            infoCell(value: restaurant.rating.formatted(.number.precision(.fractionLength(1))),
                     label: "\(restaurant.ratingCount) ratings", symbol: "star.fill")
            Divider().frame(height: 34)
            infoCell(value: restaurant.etaText, label: "delivery time", symbol: "clock.fill")
            Divider().frame(height: 34)
            infoCell(value: restaurant.minimumOrder.pkr, label: "min. order", symbol: "basket.fill")
        }
        .padding(.vertical, 12)
        .background(Color(.secondarySystemGroupedBackground))
    }

    private func infoCell(value: String, label: String, symbol: String) -> some View {
        VStack(spacing: 3) {
            Label(value, systemImage: symbol)
                .font(.subheadline.weight(.semibold))
                .labelStyle(.titleAndIcon)
            Text(label)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Menu

    private var menu: some View {
        LazyVStack(alignment: .leading, spacing: 20, pinnedViews: .sectionHeaders) {
            ForEach(restaurant.menu) { section in
                Section {
                    VStack(spacing: 10) {
                        ForEach(section.items) { item in
                            MenuItemRow(item: item) {
                                itemToCustomize = item
                            }
                        }
                    }
                    .padding(.horizontal)
                } header: {
                    Text(section.name)
                        .font(.title3.bold())
                        .padding(.horizontal)
                        .padding(.vertical, 8)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.systemGroupedBackground))
                }
            }
        }
        .padding(.bottom, 24)
    }
}

// MARK: - Menu row

private struct MenuItemRow: View {
    let item: MenuItem
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(alignment: .top, spacing: 12) {
                VStack(alignment: .leading, spacing: 5) {
                    HStack(spacing: 6) {
                        Text(item.name)
                            .font(.body.weight(.semibold))
                        if item.isPopular {
                            Text("POPULAR")
                                .font(.system(size: 9, weight: .bold))
                                .padding(.horizontal, 5)
                                .padding(.vertical, 2)
                                .background(Color.orange.opacity(0.15), in: Capsule())
                                .foregroundStyle(.orange)
                        }
                    }
                    Text(item.detail)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                    Text(item.price.pkr)
                        .font(.subheadline.weight(.semibold))
                }

                Spacer()

                Image(systemName: "plus.circle.fill")
                    .font(.title2)
                    .foregroundStyle(.orange)
            }
            .padding(12)
            .background(Color(.secondarySystemGroupedBackground),
                        in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .buttonStyle(.plain)
        .multilineTextAlignment(.leading)
    }
}
