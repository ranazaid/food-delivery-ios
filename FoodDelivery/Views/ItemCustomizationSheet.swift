import SwiftUI

struct ItemCustomizationSheet: View {
    let restaurant: Restaurant

    @StateObject private var viewModel: ItemCustomizationViewModel
    @EnvironmentObject private var cart: CartStore
    @Environment(\.dismiss) private var dismiss

    init(restaurant: Restaurant, item: MenuItem) {
        self.restaurant = restaurant
        _viewModel = StateObject(wrappedValue: ItemCustomizationViewModel(item: item))
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(viewModel.item.name)
                            .font(.headline)
                        Text(viewModel.item.detail)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 2)
                }

                ForEach(viewModel.item.customizations) { group in
                    Section {
                        ForEach(group.options) { option in
                            optionRow(option, in: group)
                        }
                    } header: {
                        Text("\(group.name)\(group.allowsMultiple ? "" : " · pick one")")
                    }
                }

                Section("Quantity") {
                    Stepper(value: $viewModel.quantity, in: 1...20) {
                        Text("\(viewModel.quantity)")
                            .font(.body.weight(.semibold))
                    }
                }
            }
            .navigationTitle("Customize")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
            .safeAreaInset(edge: .bottom) { addButton }
        }
    }

    private func optionRow(_ option: CustomizationOption, in group: CustomizationGroup) -> some View {
        Button {
            viewModel.toggle(option, in: group)
        } label: {
            HStack {
                Image(systemName: viewModel.isSelected(option, in: group)
                      ? (group.allowsMultiple ? "checkmark.square.fill" : "largecircle.fill.circle")
                      : (group.allowsMultiple ? "square" : "circle"))
                    .foregroundStyle(.orange)

                Text(option.name)
                    .foregroundStyle(.primary)

                Spacer()

                if option.extraPrice > 0 {
                    Text("+\(option.extraPrice.pkr)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }

    private var addButton: some View {
        Button {
            cart.add(viewModel.makeCartItem(), from: restaurant)
            dismiss()
        } label: {
            HStack {
                Text("Add to cart")
                Spacer()
                Text(viewModel.total.pkr)
            }
            .font(.headline)
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.orange, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            .foregroundStyle(.white)
        }
        .padding(.horizontal)
        .padding(.bottom, 8)
        .background(.bar)
    }
}
