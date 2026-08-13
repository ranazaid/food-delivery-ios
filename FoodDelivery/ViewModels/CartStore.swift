import Foundation

/// Cart state shared across tabs. One restaurant per cart, like every
/// delivery platform — adding from a different restaurant starts fresh.
@MainActor
final class CartStore: ObservableObject {

    @Published private(set) var items: [CartItem] = []
    @Published private(set) var restaurant: Restaurant?

    var itemCount: Int { items.reduce(0) { $0 + $1.quantity } }
    var subtotal: Int { items.reduce(0) { $0 + $1.lineTotal } }
    var deliveryFee: Int { restaurant?.deliveryFee ?? 0 }
    var total: Int { subtotal + deliveryFee }
    var isEmpty: Bool { items.isEmpty }

    var meetsMinimumOrder: Bool {
        guard let restaurant else { return false }
        return subtotal >= restaurant.minimumOrder
    }

    // MARK: - Mutations

    func add(_ item: CartItem, from restaurant: Restaurant) {
        if self.restaurant != restaurant {
            items.removeAll()
            self.restaurant = restaurant
        }
        // Merge identical item + options rows instead of duplicating lines.
        if let index = items.firstIndex(where: {
            $0.menuItem == item.menuItem && $0.selectedOptions == item.selectedOptions
        }) {
            items[index].quantity += item.quantity
        } else {
            items.append(item)
        }
    }

    func updateQuantity(of itemID: UUID, to quantity: Int) {
        guard let index = items.firstIndex(where: { $0.id == itemID }) else { return }
        if quantity <= 0 {
            items.remove(at: index)
        } else {
            items[index].quantity = quantity
        }
        if items.isEmpty { restaurant = nil }
    }

    func remove(_ itemID: UUID) {
        items.removeAll { $0.id == itemID }
        if items.isEmpty { restaurant = nil }
    }

    func clear() {
        items.removeAll()
        restaurant = nil
    }
}
