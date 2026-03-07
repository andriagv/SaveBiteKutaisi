# SaveBite Kutaisi

A mobile app for **reducing food waste** in Kutaisi, Georgia. Users can reserve discounted surprise boxes from local restaurants, bakeries, and cafés—food that would otherwise go to waste—and track their impact.

## What it does

- **Browse & reserve** food packages at a discount (original price vs sale price), with pickup or delivery (Glovo/Wolt).
- **My Orders** — view active and past orders, reorder, leave reviews, show QR code for pickup.
- **Eco Impact** — see how much food you’ve saved (kg), money saved (₾), meals rescued, and CO₂ avoided; levels and achievements.

## Screenshots

| Home — nearby deals & reserve | Profile — eco impact & achievements | My Orders — history & reorder |
|------------------------------|-------------------------------------|-------------------------------|
| ![Home](assets/screenshot-home.png) | ![Profile](assets/screenshot-profile-eco.png) | ![My Orders](assets/screenshot-orders.png) |

## Tech stack

- **Platform:** iOS (native)
- **UI:** SwiftUI
- **Language:** Swift
- **State:** Combine + `@Published` / `ObservableObject` (no third‑party state libraries)
- **Localization:** English + Georgian (`Localizable.strings`, in-app language toggle)
- **Data:** In-app mock data only (no backend yet)

## Requirements

- Xcode 15+
- iOS 17+

## Run

Open `SaveBiteKutaisi.xcodeproj` in Xcode and run on a simulator or device.
