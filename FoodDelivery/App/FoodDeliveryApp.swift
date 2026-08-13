import SwiftUI

@main
struct FoodDeliveryApp: App {
    @StateObject private var cart = CartStore()
    @StateObject private var orders = OrderStore()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(cart)
                .environmentObject(orders)
        }
    }
}
