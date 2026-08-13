import Foundation

/// Owns placed orders and runs one `OrderTrackingService` per active order so
/// the tracking timeline animates through its stages.
@MainActor
final class OrderStore: ObservableObject {

    @Published private(set) var orders: [Order] = []

    private var trackers: [UUID: OrderTrackingService] = [:]

    var activeOrders: [Order] { orders.filter(\.isActive) }
    var pastOrders: [Order] { orders.filter { !$0.isActive } }

    // MARK: - Placing

    @discardableResult
    func placeOrder(restaurant: Restaurant, items: [CartItem],
                    address: Address, payment: PaymentMethod) -> Order {
        let order = Order(id: UUID(), restaurant: restaurant, items: items,
                          address: address, payment: payment,
                          placedAt: .now, status: .placed)
        orders.insert(order, at: 0)
        startTracking(order.id)
        return order
    }

    func order(with id: UUID) -> Order? {
        orders.first { $0.id == id }
    }

    // MARK: - Tracking

    private func startTracking(_ orderID: UUID) {
        let tracker = OrderTrackingService { [weak self] status in
            Task { @MainActor [weak self] in
                self?.advance(orderID, to: status)
            }
        }
        trackers[orderID] = tracker
        tracker.start()
    }

    private func advance(_ orderID: UUID, to status: OrderStatus) {
        guard let index = orders.firstIndex(where: { $0.id == orderID }) else { return }
        orders[index].status = status
        if status == .delivered {
            trackers[orderID]?.cancel()
            trackers[orderID] = nil
        }
    }
}
