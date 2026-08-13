import Foundation

// MARK: - Cart

struct CartItem: Identifiable, Equatable {
    let id: UUID
    let menuItem: MenuItem
    var quantity: Int
    var selectedOptions: [CustomizationOption]

    init(id: UUID = UUID(), menuItem: MenuItem, quantity: Int,
         selectedOptions: [CustomizationOption]) {
        self.id = id
        self.menuItem = menuItem
        self.quantity = quantity
        self.selectedOptions = selectedOptions
    }

    var unitPrice: Int {
        menuItem.price + selectedOptions.reduce(0) { $0 + $1.extraPrice }
    }

    var lineTotal: Int { unitPrice * quantity }

    var optionsSummary: String {
        selectedOptions.map(\.name).joined(separator: ", ")
    }
}

// MARK: - Checkout details

struct Address: Identifiable, Equatable, Hashable {
    let id: UUID
    let label: String
    let line: String

    init(id: UUID = UUID(), label: String, line: String) {
        self.id = id
        self.label = label
        self.line = line
    }
}

enum PaymentMethod: String, CaseIterable, Identifiable {
    case cashOnDelivery = "Cash on Delivery"
    case jazzCash = "JazzCash"
    case easypaisa = "Easypaisa"
    case card = "Debit / Credit Card"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .cashOnDelivery: return "banknote"
        case .jazzCash, .easypaisa: return "iphone"
        case .card: return "creditcard"
        }
    }
}

// MARK: - Order

enum OrderStatus: Int, CaseIterable, Comparable {
    case placed
    case preparing
    case riderOnTheWay
    case delivered

    var title: String {
        switch self {
        case .placed: return "Order placed"
        case .preparing: return "Preparing your food"
        case .riderOnTheWay: return "Rider on the way"
        case .delivered: return "Delivered"
        }
    }

    var subtitle: String {
        switch self {
        case .placed: return "The restaurant has received your order."
        case .preparing: return "The kitchen is working on it — fresh and hot."
        case .riderOnTheWay: return "Your rider has picked up the order."
        case .delivered: return "Enjoy your meal!"
        }
    }

    var symbol: String {
        switch self {
        case .placed: return "checkmark.seal.fill"
        case .preparing: return "flame.fill"
        case .riderOnTheWay: return "bicycle"
        case .delivered: return "bag.fill"
        }
    }

    static func < (lhs: OrderStatus, rhs: OrderStatus) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

struct Order: Identifiable, Equatable {
    let id: UUID
    let restaurant: Restaurant
    let items: [CartItem]
    let address: Address
    let payment: PaymentMethod
    let placedAt: Date
    var status: OrderStatus

    var subtotal: Int { items.reduce(0) { $0 + $1.lineTotal } }
    var total: Int { subtotal + restaurant.deliveryFee }
    var isActive: Bool { status != .delivered }

    var shortCode: String {
        "FD-" + id.uuidString.prefix(6)
    }

    static func == (lhs: Order, rhs: Order) -> Bool {
        lhs.id == rhs.id && lhs.status == rhs.status
    }
}
