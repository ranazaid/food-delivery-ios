import SwiftUI

struct CartView: View {
    @EnvironmentObject private var cart: CartStore

    var body: some View {
        NavigationStack {
            Group {
                if cart.isEmpty {
                    emptyState
                } else {
                    cartContent
                }
            }
            .navigationTitle("Cart")
        }
    }

    // MARK: - Content

    private var cartContent: some View {
        List {
            if let restaurant = cart.restaurant {
                Section {
                    Label {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(restaurant.name).font(.headline)
                            Text(restaurant.etaText + " · " + restaurant.area)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    } icon: {
                        Text(restaurant.cuisine.emoji).font(.title2)
                    }
                }
            }

            Section("Items") {
                ForEach(cart.items) { item in
                    CartItemRow(item: item)
                }
                .onDelete { indexSet in
                    for index in indexSet { cart.remove(cart.items[index].id) }
                }
            }

            Section {
                LabeledContent("Subtotal", value: cart.subtotal.pkr)
                LabeledContent("Delivery fee", value: cart.deliveryFee.pkr)
                LabeledContent {
                    Text(cart.total.pkr).font(.headline)
                } label: {
                    Text("Total").font(.headline)
                }
            }

            if !cart.meetsMinimumOrder, let restaurant = cart.restaurant {
                Section {
                    Label("Minimum order is \(restaurant.minimumOrder.pkr) — add \((restaurant.minimumOrder - cart.subtotal).pkr) more.",
                          systemImage: "exclamationmark.triangle.fill")
                        .font(.footnote)
                        .foregroundStyle(.orange)
                }
            }
        }
        .safeAreaInset(edge: .bottom) { checkoutButton }
    }

    private var checkoutButton: some View {
        NavigationLink {
            CheckoutView()
        } label: {
            HStack {
                Text("Checkout")
                Spacer()
                Text(cart.total.pkr)
            }
            .font(.headline)
            .padding()
            .frame(maxWidth: .infinity)
            .background(cart.meetsMinimumOrder ? Color.orange : Color.gray,
                        in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            .foregroundStyle(.white)
        }
        .disabled(!cart.meetsMinimumOrder)
        .padding(.horizontal)
        .padding(.bottom, 8)
        .background(.bar)
    }

    // MARK: - Empty

    private var emptyState: some View {
        VStack(spacing: 10) {
            Image(systemName: "cart")
                .font(.system(size: 44))
                .foregroundStyle(.secondary)
            Text("Your cart is empty")
                .font(.headline)
            Text("Browse restaurants on the Home tab and add something tasty.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(32)
    }
}

// MARK: - Row

private struct CartItemRow: View {
    @EnvironmentObject private var cart: CartStore
    let item: CartItem

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            VStack(alignment: .leading, spacing: 3) {
                Text(item.menuItem.name)
                    .font(.body.weight(.medium))
                if !item.optionsSummary.isEmpty {
                    Text(item.optionsSummary)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }
                Text(item.lineTotal.pkr)
                    .font(.subheadline.weight(.semibold))
            }

            Spacer()

            HStack(spacing: 12) {
                Button {
                    cart.updateQuantity(of: item.id, to: item.quantity - 1)
                } label: {
                    Image(systemName: item.quantity == 1 ? "trash" : "minus.circle")
                }
                Text("\(item.quantity)")
                    .font(.body.weight(.semibold))
                    .frame(minWidth: 20)
                Button {
                    cart.updateQuantity(of: item.id, to: item.quantity + 1)
                } label: {
                    Image(systemName: "plus.circle")
                }
            }
            .buttonStyle(.borderless)
            .foregroundStyle(.orange)
        }
        .padding(.vertical, 2)
    }
}
