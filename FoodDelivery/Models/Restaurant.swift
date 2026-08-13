import SwiftUI

// MARK: - Cuisine

enum Cuisine: String, CaseIterable, Identifiable {
    case karahi = "Karahi"
    case biryani = "Biryani"
    case bbq = "BBQ"
    case desi = "Desi"
    case fastFood = "Fast Food"
    case chinese = "Chinese"
    case dessert = "Dessert"

    var id: String { rawValue }

    var emoji: String {
        switch self {
        case .karahi: return "🍲"
        case .biryani: return "🍛"
        case .bbq: return "🍢"
        case .desi: return "🥘"
        case .fastFood: return "🍔"
        case .chinese: return "🍜"
        case .dessert: return "🍮"
        }
    }
}

// MARK: - Restaurant

struct Restaurant: Identifiable, Equatable {
    let id: UUID
    let name: String
    let cuisine: Cuisine
    let area: String
    let rating: Double
    let ratingCount: Int
    let etaMinutes: ClosedRange<Int>
    let deliveryFee: Int          // PKR
    let minimumOrder: Int         // PKR
    let accentColor: Color
    let menu: [MenuSection]

    var etaText: String { "\(etaMinutes.lowerBound)–\(etaMinutes.upperBound) min" }

    static func == (lhs: Restaurant, rhs: Restaurant) -> Bool { lhs.id == rhs.id }
}

// MARK: - Menu

struct MenuSection: Identifiable {
    let id = UUID()
    let name: String
    let items: [MenuItem]
}

struct MenuItem: Identifiable, Equatable {
    let id: UUID
    let name: String
    let detail: String
    let price: Int                // PKR
    let isPopular: Bool
    let customizations: [CustomizationGroup]

    init(id: UUID = UUID(), name: String, detail: String, price: Int,
         isPopular: Bool = false, customizations: [CustomizationGroup] = []) {
        self.id = id
        self.name = name
        self.detail = detail
        self.price = price
        self.isPopular = isPopular
        self.customizations = customizations
    }

    static func == (lhs: MenuItem, rhs: MenuItem) -> Bool { lhs.id == rhs.id }
}

// MARK: - Customization

struct CustomizationGroup: Identifiable {
    let id = UUID()
    let name: String
    let allowsMultiple: Bool
    let options: [CustomizationOption]
}

struct CustomizationOption: Identifiable, Equatable, Hashable {
    let id: UUID
    let name: String
    let extraPrice: Int           // PKR, 0 for included options

    init(id: UUID = UUID(), name: String, extraPrice: Int = 0) {
        self.id = id
        self.name = name
        self.extraPrice = extraPrice
    }
}

// MARK: - Currency

extension Int {
    /// Formats a rupee amount as "Rs 1,250".
    var pkr: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        let digits = formatter.string(from: NSNumber(value: self)) ?? "\(self)"
        return "Rs \(digits)"
    }
}
