//
//  DomainModels.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import Foundation
import CoreLocation
import SwiftUI

struct Location: Identifiable, Hashable {
    let id = UUID()
    let latitude: Double
    let longitude: Double

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}

struct Restaurant: Identifiable, Hashable {
    let id: UUID
    let name: String
    let nameGeo: String
    let category: RestaurantCategory
    let rating: Double
    let distance: Double
    let imageName: String
    let location: Location
    let address: String
    let addressGeo: String
}

enum RestaurantCategory: String, CaseIterable, Identifiable {
    case all
    case bakery
    case restaurant
    case cafe
    case grocery
    case asian
    case georgian

    var id: String { rawValue }

    var displayNameKey: LocalizedStringKey {
        switch self {
        case .all: return L10n.categoryAll
        case .bakery: return L10n.categoryBakery
        case .restaurant: return L10n.categoryRestaurant
        case .cafe: return L10n.categoryCafe
        case .grocery: return L10n.categoryGrocery
        case .asian: return L10n.categoryAsian
        case .georgian: return L10n.categoryGeorgian
        }
    }
}

struct FoodPackage: Identifiable, Hashable {
    let id: UUID
    let restaurant: Restaurant
    let description: String
    let descriptionGeo: String
    let originalPrice: Int
    let salePrice: Int
    let pickupStart: String
    let pickupEnd: String
    let itemsLeft: Int
    let images: [String]
    let allergens: [String]
    let whatYouMightGet: [String]
    let reviews: [Review]
}

struct Review: Identifiable, Hashable {
    let id = UUID()
    let author: String
    let comment: String
    let rating: Double
    let dateDescription: String
}

struct Order: Identifiable, Hashable {
    let id: String
    let package: FoodPackage
    let date: Date
    let status: OrderStatus
    let pickupMethod: PickupMethod
    let qrCodeValue: String
    let deliveryProvider: DeliveryProvider?
}

enum OrderStatus: String, Identifiable, CaseIterable {
    case ready
    case inTransit
    case completed
    case cancelled

    var id: String { rawValue }

    var labelKey: LocalizedStringKey {
        switch self {
        case .ready: return L10n.statusReady
        case .inTransit: return L10n.statusDelivered
        case .completed: return L10n.statusCompleted
        case .cancelled: return L10n.statusCancelled
        }
    }

    var tintColor: ThemeColor {
        switch self {
        case .ready: return .accent
        case .inTransit: return .secondary
        case .completed: return .primary
        case .cancelled: return .warning
        }
    }
}

enum PickupMethod: String, CaseIterable, Identifiable {
    case pickup
    case delivery

    var id: String { rawValue }

    var titleKey: LocalizedStringKey {
        switch self {
        case .pickup: return L10n.pickupSelf
        case .delivery: return L10n.pickupDelivery
        }
    }

    var subtitleKey: LocalizedStringKey {
        switch self {
        case .pickup: return L10n.pickupSelfSubtitle
        case .delivery: return L10n.pickupDeliverySubtitle
        }
    }

    var iconName: String {
        switch self {
        case .pickup: return "figure.walk"
        case .delivery: return "bicycle"
        }
    }
}

enum PaymentMethod: String, CaseIterable, Identifiable {
    case tbc
    case bog
    case applePay
    case cash

    var id: String { rawValue }

    var titleKey: LocalizedStringKey {
        switch self {
        case .tbc: return L10n.paymentTbc
        case .bog: return L10n.paymentBog
        case .applePay: return L10n.paymentApple
        case .cash: return L10n.paymentCash
        }
    }

    var iconName: String {
        switch self {
        case .tbc: return "creditcard"
        case .bog: return "creditcard.fill"
        case .applePay: return "apple.logo"
        case .cash: return "larisign.circle"
        }
    }
}

enum DeliveryProvider: String, CaseIterable, Identifiable {
    case glovo
    case wolt

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .glovo: return "Glovo"
        case .wolt: return "Wolt"
        }
    }

    var iconName: String {
        switch self {
        case .glovo: return "bolt.fill"
        case .wolt: return "wind"
        }
    }
}

enum ReservationStep: Int, CaseIterable {
    case pickupMethod = 0
    case paymentMethod = 1
    case confirmation = 2

    var titleKey: LocalizedStringKey {
        switch self {
        case .pickupMethod: return L10n.stepPickup
        case .paymentMethod: return L10n.stepPayment
        case .confirmation: return L10n.stepConfirm
        }
    }
}

struct ReservationDraft {
    var package: FoodPackage
    var selectedPickup: PickupMethod = .pickup
    var selectedProvider: DeliveryProvider = .glovo
    var selectedPayment: PaymentMethod = .applePay
    var includeCutlery: Bool = false

    var totalPrice: Int {
        selectedPickup == .delivery ? package.salePrice + 2 : package.salePrice
    }

    var feeDescription: String {
        selectedPickup == .delivery ? "2₾" : L10n.pickupFreeText.localizedString()
    }
}

extension ReservationDraft: Identifiable {
    var id: UUID { package.id }
}

