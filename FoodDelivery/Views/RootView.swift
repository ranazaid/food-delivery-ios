import SwiftUI

struct RootView: View {
    @EnvironmentObject private var cart: CartStore
    @EnvironmentObject private var orders: OrderStore

    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("Home", systemImage: "house.fill") }

            CartView()
                .tabItem { Label("Cart", systemImage: "cart.fill") }
                .badge(cart.itemCount)

            OrderHistoryView()
                .tabItem { Label("Orders", systemImage: "bag.fill") }
                .badge(orders.activeOrders.count)
        }
        .tint(.orange)
    }
}
