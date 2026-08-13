import SwiftUI

struct OrderHistoryView: View {
    @EnvironmentObject private var orders: OrderStore

    var body: some View {
        NavigationStack {
            Group {
                if orders.orders.isEmpty {
                    emptyState
                } else {
                    orderList
                }
            }
            .navigationTitle("Orders")
        }
    }

    private var orderList: some View {
        List {
            if !orders.activeOrders.isEmpty {
                Section("Active") {
                    ForEach(orders.activeOrders) { order in
                        NavigationLink {
                            OrderTrackingView(orderID: order.id)
                        } label: {
                            OrderRow(order: order)
                        }
                    }
                }
            }

            if !orders.pastOrders.isEmpty {
                Section("Past orders") {
                    ForEach(orders.pastOrders) { order in
                        NavigationLink {
                            OrderTrackingView(orderID: order.id)
                        } label: {
                            OrderRow(order: order)
                        }
                    }
                }
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 10) {
            Image(systemName: "bag")
                .font(.system(size: 44))
                .foregroundStyle(.secondary)
            Text("No orders yet")
                .font(.headline)
            Text("Your active and past orders will show up here.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(32)
    }
}

// MARK: - Row

private struct OrderRow: View {
    let order: Order

    var body: some View {
        HStack(spacing: 12) {
            Text(order.restaurant.cuisine.emoji)
                .font(.title2)
                .frame(width: 44, height: 44)
                .background(order.restaurant.accentColor.opacity(0.15), in: Circle())

            VStack(alignment: .leading, spacing: 3) {
                Text(order.restaurant.name)
                    .font(.body.weight(.semibold))
                Text("\(order.items.reduce(0) { $0 + $1.quantity }) items · \(order.total.pkr)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                statusBadge
            }

            Spacer()

            Text(order.placedAt, format: .dateTime.hour().minute())
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 3)
    }

    private var statusBadge: some View {
        Label(order.status.title, systemImage: order.status.symbol)
            .font(.caption2.weight(.semibold))
            .foregroundStyle(order.isActive ? .orange : .green)
    }
}
