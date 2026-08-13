import SwiftUI

/// Live tracking timeline. The order's status advances via the timer-driven
/// `OrderTrackingService`, and each stage animates in as it activates.
struct OrderTrackingView: View {
    let orderID: UUID

    @EnvironmentObject private var orders: OrderStore

    var body: some View {
        Group {
            if let order = orders.order(with: orderID) {
                content(for: order)
            } else {
                Text("Order not found")
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("Order tracking")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func content(for order: Order) -> some View {
        ScrollView {
            VStack(spacing: 20) {
                headerCard(for: order)
                timeline(for: order)
                summaryCard(for: order)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .animation(.spring(response: 0.5, dampingFraction: 0.8), value: order.status)
    }

    // MARK: - Header

    private func headerCard(for order: Order) -> some View {
        VStack(spacing: 6) {
            Text(order.status == .delivered ? "🎉" : order.restaurant.cuisine.emoji)
                .font(.system(size: 48))
            Text(order.status.title)
                .font(.title3.bold())
            Text(order.status == .delivered
                 ? "Delivered to \(order.address.label.lowercased()) · \(order.total.pkr) \(order.payment == .cashOnDelivery ? "to pay in cash" : "paid")"
                 : "Estimated arrival \(order.restaurant.etaText) · Order \(order.shortCode)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(Color(.secondarySystemGroupedBackground),
                    in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    // MARK: - Timeline

    private func timeline(for order: Order) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(OrderStatus.allCases, id: \.rawValue) { stage in
                TimelineStageRow(stage: stage,
                                 state: state(of: stage, in: order),
                                 isLast: stage == .delivered)
            }
        }
        .padding(18)
        .background(Color(.secondarySystemGroupedBackground),
                    in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private func state(of stage: OrderStatus, in order: Order) -> TimelineStageRow.State {
        if stage < order.status { return .done }
        if stage == order.status { return order.status == .delivered ? .done : .active }
        return .upcoming
    }

    // MARK: - Summary

    private func summaryCard(for order: Order) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(order.restaurant.name)
                .font(.headline)

            ForEach(order.items) { item in
                HStack {
                    Text("\(item.quantity)× \(item.menuItem.name)")
                    Spacer()
                    Text(item.lineTotal.pkr)
                        .foregroundStyle(.secondary)
                }
                .font(.subheadline)
            }

            Divider()

            HStack {
                Label(order.address.label, systemImage: "mappin.and.ellipse")
                Spacer()
                Label(order.payment.rawValue, systemImage: order.payment.symbol)
            }
            .font(.caption)
            .foregroundStyle(.secondary)

            HStack {
                Text("Total").font(.headline)
                Spacer()
                Text(order.total.pkr).font(.headline)
            }
        }
        .padding(16)
        .background(Color(.secondarySystemGroupedBackground),
                    in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

// MARK: - Stage row

struct TimelineStageRow: View {
    enum State { case done, active, upcoming }

    let stage: OrderStatus
    let state: State
    let isLast: Bool

    @SwiftUI.State private var pulse = false

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            VStack(spacing: 0) {
                stageIcon
                if !isLast {
                    Rectangle()
                        .fill(state == .done ? Color.orange : Color(.systemGray4))
                        .frame(width: 3, height: 40)
                }
            }

            VStack(alignment: .leading, spacing: 3) {
                Text(stage.title)
                    .font(.body.weight(state == .active ? .bold : .medium))
                    .foregroundStyle(state == .upcoming ? .secondary : .primary)
                Text(stage.subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .opacity(state == .upcoming ? 0.6 : 1)
            }
            .padding(.bottom, 16)

            Spacer()
        }
    }

    private var stageIcon: some View {
        ZStack {
            Circle()
                .fill(state == .upcoming ? Color(.systemGray5) : Color.orange)
                .frame(width: 34, height: 34)
                .scaleEffect(state == .active && pulse ? 1.15 : 1)

            Image(systemName: state == .done ? "checkmark" : stage.symbol)
                .font(.system(size: 14, weight: .bold))
                .foregroundStyle(state == .upcoming ? Color(.systemGray) : .white)
        }
        .onAppear { startPulseIfNeeded() }
        .onChange(of: state == .active) { _ in startPulseIfNeeded() }
    }

    private func startPulseIfNeeded() {
        guard state == .active else { pulse = false; return }
        withAnimation(.easeInOut(duration: 0.7).repeatForever(autoreverses: true)) {
            pulse = true
        }
    }
}
