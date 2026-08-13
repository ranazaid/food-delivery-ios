import SwiftUI

/// All demo content: restaurants, menus, saved addresses. Prices are PKR and
/// portions/naming follow what you'd actually see on a Lahore delivery app.
enum MockDataService {

    // MARK: - Shared customization groups

    private static var spiceLevel: CustomizationGroup {
        CustomizationGroup(name: "Spice level", allowsMultiple: false, options: [
            CustomizationOption(name: "Mild"),
            CustomizationOption(name: "Medium"),
            CustomizationOption(name: "Extra spicy"),
        ])
    }

    private static var naanExtras: CustomizationGroup {
        CustomizationGroup(name: "Add-ons", allowsMultiple: true, options: [
            CustomizationOption(name: "Extra naan", extraPrice: 60),
            CustomizationOption(name: "Garlic naan", extraPrice: 120),
            CustomizationOption(name: "Fresh salad", extraPrice: 100),
            CustomizationOption(name: "Raita", extraPrice: 80),
        ])
    }

    private static var drinkExtras: CustomizationGroup {
        CustomizationGroup(name: "Drinks", allowsMultiple: true, options: [
            CustomizationOption(name: "Soft drink (regular)", extraPrice: 120),
            CustomizationOption(name: "Mint margarita", extraPrice: 250),
            CustomizationOption(name: "Lassi", extraPrice: 220),
        ])
    }

    private static var portionSize: CustomizationGroup {
        CustomizationGroup(name: "Portion", allowsMultiple: false, options: [
            CustomizationOption(name: "Half"),
            CustomizationOption(name: "Full", extraPrice: 550),
        ])
    }

    // MARK: - Restaurants

    static let restaurants: [Restaurant] = [
        Restaurant(
            id: UUID(), name: "Karahi Junction", cuisine: .karahi,
            area: "Gulberg III, Lahore", rating: 4.7, ratingCount: 2841,
            etaMinutes: 35...50, deliveryFee: 149, minimumOrder: 500,
            accentColor: .orange,
            menu: [
                MenuSection(name: "Karahi", items: [
                    MenuItem(name: "Chicken Karahi", detail: "Desi-style karahi in tomato gravy, green chillies and fresh adrak.",
                             price: 1650, isPopular: true, customizations: [portionSize, spiceLevel, naanExtras]),
                    MenuItem(name: "Mutton Karahi", detail: "Slow-cooked mutton karahi with desi ghee tarka.",
                             price: 2850, isPopular: true, customizations: [portionSize, spiceLevel, naanExtras]),
                    MenuItem(name: "Namkeen Karahi", detail: "Peshawari-style salt and black pepper mutton karahi.",
                             price: 2950, customizations: [portionSize, naanExtras]),
                ]),
                MenuSection(name: "Sides", items: [
                    MenuItem(name: "Roghni Naan", detail: "Sesame-topped naan, baked to order.", price: 90),
                    MenuItem(name: "Dal Makhani", detail: "Creamy slow-cooked black dal.", price: 550, customizations: [spiceLevel]),
                    MenuItem(name: "Fresh Raita", detail: "Zeera raita with mint.", price: 120),
                ]),
            ]
        ),
        Restaurant(
            id: UUID(), name: "Biryani Adda", cuisine: .biryani,
            area: "Johar Town, Lahore", rating: 4.5, ratingCount: 5210,
            etaMinutes: 25...40, deliveryFee: 99, minimumOrder: 350,
            accentColor: .yellow,
            menu: [
                MenuSection(name: "Biryani", items: [
                    MenuItem(name: "Chicken Biryani", detail: "Karachi-style masala biryani with aloo and shami raita.",
                             price: 420, isPopular: true, customizations: [spiceLevel, drinkExtras]),
                    MenuItem(name: "Sindhi Biryani", detail: "Extra masalaydar with green chillies and dried plums.",
                             price: 480, customizations: [spiceLevel, drinkExtras]),
                    MenuItem(name: "Beef Pulao", detail: "Bannu-style beef pulao with kabuli chanay.",
                             price: 550, customizations: [drinkExtras]),
                ]),
                MenuSection(name: "Extras", items: [
                    MenuItem(name: "Shami Kabab (2 pc)", detail: "Beef shami with imli chutney.", price: 180),
                    MenuItem(name: "Kachumber Salad", detail: "Onion, tomato, cucumber, lemon.", price: 100),
                ]),
            ]
        ),
        Restaurant(
            id: UUID(), name: "Sizzling Seekh", cuisine: .bbq,
            area: "MM Alam Road, Lahore", rating: 4.6, ratingCount: 1932,
            etaMinutes: 40...55, deliveryFee: 179, minimumOrder: 600,
            accentColor: .red,
            menu: [
                MenuSection(name: "BBQ Platters", items: [
                    MenuItem(name: "Seekh Kabab (4 pc)", detail: "Charcoal-grilled beef seekh kabab with chutney and naan.",
                             price: 980, isPopular: true, customizations: [spiceLevel, naanExtras]),
                    MenuItem(name: "Chicken Malai Boti", detail: "Creamy marinated boneless boti, grilled on skewers.",
                             price: 1150, isPopular: true, customizations: [naanExtras, drinkExtras]),
                    MenuItem(name: "Chicken Tikka (leg)", detail: "Classic charcoal tikka with masala coating.",
                             price: 620, customizations: [spiceLevel]),
                    MenuItem(name: "Mutton Chops (6 pc)", detail: "Marinated champs grilled over coals.",
                             price: 2450, customizations: [spiceLevel, naanExtras]),
                ]),
            ]
        ),
        Restaurant(
            id: UUID(), name: "Desi Daigh", cuisine: .desi,
            area: "Anarkali, Lahore", rating: 4.3, ratingCount: 3465,
            etaMinutes: 30...45, deliveryFee: 129, minimumOrder: 400,
            accentColor: .brown,
            menu: [
                MenuSection(name: "Nashta & Curries", items: [
                    MenuItem(name: "Beef Nihari", detail: "Overnight nihari with bong meat, served with kulcha.",
                             price: 750, isPopular: true, customizations: [spiceLevel, naanExtras]),
                    MenuItem(name: "Chicken Haleem", detail: "Wheat and lentil haleem with crispy onions.",
                             price: 480, customizations: [spiceLevel]),
                    MenuItem(name: "Murgh Chanay", detail: "Lahori chikar chanay with chicken.", price: 520),
                    MenuItem(name: "Daal Chawal", detail: "Tarka daal on steamed rice with achaar.", price: 350),
                ]),
            ]
        ),
        Restaurant(
            id: UUID(), name: "Crunch Burger Co.", cuisine: .fastFood,
            area: "DHA Phase 5, Lahore", rating: 4.2, ratingCount: 4108,
            etaMinutes: 20...35, deliveryFee: 99, minimumOrder: 300,
            accentColor: .pink,
            menu: [
                MenuSection(name: "Burgers", items: [
                    MenuItem(name: "Zinger Supreme", detail: "Crispy fillet, spicy mayo, fresh iceberg.",
                             price: 590, isPopular: true,
                             customizations: [
                                CustomizationGroup(name: "Make it a meal", allowsMultiple: true, options: [
                                    CustomizationOption(name: "Fries", extraPrice: 250),
                                    CustomizationOption(name: "Soft drink", extraPrice: 120),
                                    CustomizationOption(name: "Extra cheese", extraPrice: 90),
                                ]),
                             ]),
                    MenuItem(name: "Beef Smash Burger", detail: "Double smashed patties, cheddar, house sauce.",
                             price: 850, customizations: [drinkExtras]),
                    MenuItem(name: "Loaded Fries", detail: "Cheese sauce, jalapeños, chicken bites.", price: 480),
                ]),
            ]
        ),
        Restaurant(
            id: UUID(), name: "Dragon Wok", cuisine: .chinese,
            area: "Model Town Link Road, Lahore", rating: 4.1, ratingCount: 1577,
            etaMinutes: 30...45, deliveryFee: 139, minimumOrder: 500,
            accentColor: .green,
            menu: [
                MenuSection(name: "Desi Chinese", items: [
                    MenuItem(name: "Chicken Manchurian", detail: "Sweet and spicy manchurian with egg fried rice.",
                             price: 780, isPopular: true, customizations: [spiceLevel]),
                    MenuItem(name: "Chicken Chowmein", detail: "Wok-tossed noodles with vegetables.", price: 650),
                    MenuItem(name: "Hot & Sour Soup", detail: "Classic starter, serves two.", price: 420),
                ]),
            ]
        ),
        Restaurant(
            id: UUID(), name: "Meetha Khaas", cuisine: .dessert,
            area: "Liberty Market, Lahore", rating: 4.8, ratingCount: 2244,
            etaMinutes: 25...40, deliveryFee: 119, minimumOrder: 300,
            accentColor: .purple,
            menu: [
                MenuSection(name: "Mithai & Desserts", items: [
                    MenuItem(name: "Gulab Jamun (6 pc)", detail: "Warm khoya gulab jamun in sheera.",
                             price: 450, isPopular: true),
                    MenuItem(name: "Gajar ka Halwa", detail: "Winter special with khoya and dry fruit.", price: 550),
                    MenuItem(name: "Kheer", detail: "Slow-cooked rice kheer with pista.", price: 320),
                    MenuItem(name: "Kulfi Falooda", detail: "Khoya kulfi with falooda and rabri.", price: 480),
                ]),
            ]
        ),
    ]

    // MARK: - Saved addresses

    static let savedAddresses: [Address] = [
        Address(label: "Home", line: "House 42, Street 7, Wapda Town, Lahore"),
        Address(label: "Office", line: "3rd Floor, Arfa Tower, Ferozepur Road, Lahore"),
        Address(label: "Ammi's place", line: "House 118, Block C, Model Town, Lahore"),
    ]
}
