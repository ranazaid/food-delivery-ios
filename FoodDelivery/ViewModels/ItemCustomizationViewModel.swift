import Foundation

/// Drives the customization sheet: option selection per group, quantity and
/// the running total shown on the add-to-cart button.
@MainActor
final class ItemCustomizationViewModel: ObservableObject {

    let item: MenuItem

    @Published var quantity = 1
    @Published private(set) var selections: [UUID: Set<UUID>] = [:]

    init(item: MenuItem) {
        self.item = item
        // Single-choice groups start with their first (included) option.
        for group in item.customizations where !group.allowsMultiple {
            if let first = group.options.first {
                selections[group.id] = [first.id]
            }
        }
    }

    // MARK: - Selection

    func isSelected(_ option: CustomizationOption, in group: CustomizationGroup) -> Bool {
        selections[group.id]?.contains(option.id) ?? false
    }

    func toggle(_ option: CustomizationOption, in group: CustomizationGroup) {
        var current = selections[group.id] ?? []
        if group.allowsMultiple {
            if current.contains(option.id) {
                current.remove(option.id)
            } else {
                current.insert(option.id)
            }
        } else {
            current = [option.id]
        }
        selections[group.id] = current
    }

    // MARK: - Totals

    var selectedOptions: [CustomizationOption] {
        item.customizations.flatMap { group in
            group.options.filter { selections[group.id]?.contains($0.id) ?? false }
        }
    }

    var unitPrice: Int {
        item.price + selectedOptions.reduce(0) { $0 + $1.extraPrice }
    }

    var total: Int { unitPrice * quantity }

    func makeCartItem() -> CartItem {
        CartItem(menuItem: item, quantity: quantity, selectedOptions: selectedOptions)
    }
}
