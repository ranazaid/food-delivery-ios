# FoodDelivery

A complete food-ordering experience — browse, customize, check out and watch your order ride to your door.

> **Note**: This is a clean-room demo reimplementation of patterns from my production client work on a food delivery platform. It contains no proprietary code, assets or data — everything here was written from scratch with mock data. Screenshots are from the original app design.

![CI](https://github.com/ranazaid/food-delivery-ios/actions/workflows/ci.yml/badge.svg) ![Swift](https://img.shields.io/badge/Swift-5.9-F05138?logo=swift&logoColor=white) ![Platform](https://img.shields.io/badge/iOS-16%2B-blue) ![Architecture](https://img.shields.io/badge/Architecture-MVVM-orange) ![License](https://img.shields.io/badge/License-MIT-green)

| ![](Screenshots/1.png) | ![](Screenshots/2.png) | ![](Screenshots/3.png) |
|---|---|---|

The production app I worked on shipped restaurant listings, checkout, live order tracking and push notifications on REST APIs. This demo rebuilds the full client-side flow with the same architecture, driven entirely by local mock data — Lahore restaurants, desi menus and PKR prices included.

## Features

- **Restaurant discovery** — scrollable home feed with cuisine filter chips (Karahi, Biryani, BBQ, Desi…), ratings, delivery ETA and fees, plus search that matches restaurants, areas *and* dish names
- **Menu & customization** — sectioned menus with popular badges; every item opens a customization sheet with single-choice groups (spice level, portion), multi-select add-ons and a live-priced add-to-cart button
- **Cart & checkout** — quantity steppers, identical-line merging, minimum-order enforcement, saved addresses, mock payment methods (Cash on Delivery, JazzCash, Easypaisa, card) and a full order summary
- **Live order tracking** — animated status timeline (placed → preparing → rider on the way → delivered) driven by a timer-based mock of the realtime feed; the active stage pulses and the connector fills as stages complete
- **Order history** — active orders with live status badges plus past orders, each reopening the tracking screen as a receipt

## Architecture

MVVM with two shared stores injected as environment objects: `CartStore` (one-restaurant cart with line merging and minimum-order rules) and `OrderStore`, which spins up a timer-driven `OrderTrackingService` per active order — the same seam where the production app consumed socket updates and push notifications. Screen-local view models (`HomeViewModel`, `ItemCustomizationViewModel`) keep filtering and option-selection logic out of the views. All seed content lives in `MockDataService`.

```
FoodDelivery/
├── App/            FoodDeliveryApp
├── Models/         Restaurant, MenuSection, MenuItem, CustomizationGroup,
│                   CartItem, Order, OrderStatus, Address, PaymentMethod
├── Services/       MockDataService, OrderTrackingService
├── ViewModels/     HomeViewModel, CartStore, OrderStore,
│                   ItemCustomizationViewModel
└── Views/          Home, RestaurantDetail, ItemCustomizationSheet,
                    Cart, Checkout, OrderTracking, OrderHistory
```

## Getting Started

Open `FoodDelivery.xcodeproj` in Xcode 15+ and run. No dependencies, no configuration — all data is mocked locally.

Try it: add a karahi to the cart, check out with Cash on Delivery, and stay on the tracking screen — the order goes from placed to delivered in about 25 seconds.

---

Built by [Zaid Mubbasher](https://github.com/ranazaid) · [Portfolio](https://zaid-mubbashar.vercel.app) · [LinkedIn](https://www.linkedin.com/in/zaid-mubbasher-353255199)
