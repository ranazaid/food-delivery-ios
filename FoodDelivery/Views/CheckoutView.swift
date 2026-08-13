import SwiftUI

struct CheckoutView: View {
    @EnvironmentObject private var cart: CartStore
    @EnvironmentObject private var orders: OrderStore

    @State private var selectedAddress = MockDataService.savedAddresses[0]
    @State private var selectedPayment: PaymentMethod = .cashOnDelivery
    @State private var riderNote = ""
    @State private var placedOrderID: UUID?
    @State private var showTracking = false

    var body: some View {
        List {
            addressSection
            paymentSection
            summarySection
        }
        .navigationTitle("Checkout")
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) { placeOrderButton }
        .fullScreenCover(isPresented: $showTracking, onDismiss: { placedOrderID = nil }) {
            if let id = placedOrderID {
                NavigationStack {
                    OrderTrackingView(orderID: id)
                        .toolbar {
                            ToolbarItem(placement: .confirmationAction) {
                                Button("Done") { showTracking = false }
                            }
                        }
                }
            }
        }
    }

    // MARK: - Sections

    private var addressSection: some View {
        Section("Deliver to") {
            ForEach(MockDataService.savedAddresses) { address in
                Button {
                    selectedAddress = address
                } label: {
                    HStack {
                        Image(systemName: selectedAddress == address
                              ? "largecircle.fill.circle" : "circle")
                            .foregroundStyle(.orange)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(address.label)
                                .font(.body.weight(.medium))
                                .foregroundStyle(.primary)
                            Text(address.line)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }

            TextField("Note for the rider (optional)", text: $riderNote)
        }
    }

    private var paymentSection: some View {
        Section("Payment method") {
            ForEach(PaymentMethod.allCases) { method in
                Button {
                    selectedPayment = method
                } label: {
                    HStack {
                        Image(systemName: selectedPayment == method
                              ? "largecircle.fill.circle" : "circle")
                            .foregroundStyle(.orange)
                        Label(method.rawValue, systemImage: method.symbol)
                            .foregroundStyle(.primary)
                    }
                }
            }
        }
    }

    private var summarySection: some View {
        Section("Order summary") {
            ForEach(cart.items) { item in
                HStack {
                    Text("\(item.quantity)×")
                        .foregroundStyle(.secondary)
                    Text(item.menuItem.name)
                    Spacer()
                    Text(item.lineTotal.pkr)
                        .foregroundStyle(.secondary)
                }
                .font(.subheadline)
            }
            LabeledContent("Delivery fee", value: cart.deliveryFee.pkr)
            LabeledContent {
                Text(cart.total.pkr).font(.headline)
            } label: {
                Text("Total").font(.headline)
            }
        }
    }

    // MARK: - Place order

    private var placeOrderButton: some View {
        Button {
            placeOrder()
        } label: {
            Text("Place order · \(cart.total.pkr)")
                .font(.headline)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.orange, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                .foregroundStyle(.white)
        }
        .disabled(cart.isEmpty)
        .padding(.horizontal)
        .padding(.bottom, 8)
        .background(.bar)
    }

    private func placeOrder() {
        guard let restaurant = cart.restaurant else { return }
        let order = orders.placeOrder(restaurant: restaurant,
                                      items: cart.items,
                                      address: selectedAddress,
                                      payment: selectedPayment)
        cart.clear()
        placedOrderID = order.id
        showTracking = true
    }
}
