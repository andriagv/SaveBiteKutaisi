//
//  Localization.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import Foundation
import SwiftUI

enum L10n {
    static let appTitle: LocalizedStringKey = "app_title"
    static let homeTitle: LocalizedStringKey = "home_title"
    static let browseTitle: LocalizedStringKey = "browse_title"
    static let ordersTitle: LocalizedStringKey = "orders_title"
    static let profileTitle: LocalizedStringKey = "profile_title"
    static let favoritesTitle: LocalizedStringKey = "favorites_title"

    static let mapListToggle: LocalizedStringKey = "map_list_toggle"
    static let nearbyDeals: LocalizedStringKey = "nearby_deals"
    static let reserveButton: LocalizedStringKey = "reserve_button"
    static let soldOut: LocalizedStringKey = "sold_out"
    static let itemsLeft: LocalizedStringKey = "items_left"
    static let distanceAway: LocalizedStringKey = "distance_away"
    static let pickupWindow: LocalizedStringKey = "pickup_window"
    static let originalPrice: LocalizedStringKey = "original_price"
    static let salePrice: LocalizedStringKey = "sale_price"
    static let georgianToggle: LocalizedStringKey = "georgian_toggle"

    static let filterDistance: LocalizedStringKey = "filter_distance"
    static let filterPrice: LocalizedStringKey = "filter_price"
    static let filterCategory: LocalizedStringKey = "filter_category"
    static let filterSort: LocalizedStringKey = "filter_sort"
    static let sortDistance: LocalizedStringKey = "sort_distance"
    static let sortPrice: LocalizedStringKey = "sort_price"
    static let sortRating: LocalizedStringKey = "sort_rating"
    static let pullToRefresh: LocalizedStringKey = "pull_to_refresh"
    static let loading: LocalizedStringKey = "loading"

    static let detailsWhatYouGet: LocalizedStringKey = "details_what_you_get"
    static let detailsAllergens: LocalizedStringKey = "details_allergens"
    static let detailsPickupAddress: LocalizedStringKey = "details_pickup_address"
    static let detailsPickupTime: LocalizedStringKey = "details_pickup_time"
    static let reserveForPrice: LocalizedStringKey = "reserve_for_price"
    static let addToFavorites: LocalizedStringKey = "add_to_favorites"
    static let reviewsTitle: LocalizedStringKey = "reviews_title"
    static let seeAllReviews: LocalizedStringKey = "see_all_reviews"

    static let stepPickup: LocalizedStringKey = "step_pickup"
    static let stepPayment: LocalizedStringKey = "step_payment"
    static let stepConfirm: LocalizedStringKey = "step_confirm"

    static let pickupSelf: LocalizedStringKey = "pickup_self"
    static let pickupSelfSubtitle: LocalizedStringKey = "pickup_self_subtitle"
    static let pickupDelivery: LocalizedStringKey = "pickup_delivery"
    static let pickupDeliverySubtitle: LocalizedStringKey = "pickup_delivery_subtitle"
    static let pickupFreeText: LocalizedStringKey = "pickup_free"
    static let deliveryFee: LocalizedStringKey = "delivery_fee"

    static let paymentTbc: LocalizedStringKey = "payment_tbc"
    static let paymentBog: LocalizedStringKey = "payment_bog"
    static let paymentApple: LocalizedStringKey = "payment_apple"
    static let paymentCash: LocalizedStringKey = "payment_cash"

    static let orderSummary: LocalizedStringKey = "order_summary"
    static let orderItems: LocalizedStringKey = "order_items"
    static let total: LocalizedStringKey = "total"
    static let confirmReservation: LocalizedStringKey = "confirm_reservation"
    static let successTitle: LocalizedStringKey = "success_title"
    static let successSubtitle: LocalizedStringKey = "success_subtitle"
    static let viewMyOrders: LocalizedStringKey = "view_my_orders"

    static let categoryAll: LocalizedStringKey = "category_all"
    static let categoryBakery: LocalizedStringKey = "category_bakery"
    static let categoryRestaurant: LocalizedStringKey = "category_restaurant"
    static let categoryCafe: LocalizedStringKey = "category_cafe"
    static let categoryGrocery: LocalizedStringKey = "category_grocery"
    static let categoryAsian: LocalizedStringKey = "category_asian"
    static let categoryGeorgian: LocalizedStringKey = "category_georgian"

    static let statusReady: LocalizedStringKey = "status_ready"
    static let statusDelivered: LocalizedStringKey = "status_delivered"
    static let statusCompleted: LocalizedStringKey = "status_completed"
    static let statusCancelled: LocalizedStringKey = "status_cancelled"

    static let activeOrders: LocalizedStringKey = "active_orders"
    static let pastOrders: LocalizedStringKey = "past_orders"
    static let reorder: LocalizedStringKey = "reorder"
    static let leaveReview: LocalizedStringKey = "leave_review"
    static let showQRCode: LocalizedStringKey = "show_qr_code"

    static let orderNumber: LocalizedStringKey = "order_number"
    static let getDirections: LocalizedStringKey = "get_directions"
    static let pickupCountdown: LocalizedStringKey = "pickup_countdown"
    static let support: LocalizedStringKey = "support"
    static let contactSupport: LocalizedStringKey = "contact_support"

    static let ecoImpactTitle: LocalizedStringKey = "eco_impact_title"
    static let ecoImpactSubtitle: LocalizedStringKey = "eco_impact_subtitle"
    static let ecoImpactMoney: LocalizedStringKey = "eco_impact_money"
    static let ecoImpactMeals: LocalizedStringKey = "eco_impact_meals"
    static let ecoImpactCO2: LocalizedStringKey = "eco_impact_co2"
    static let pointsTitle: LocalizedStringKey = "points_title"
    static let achievementsTitle: LocalizedStringKey = "achievements_title"
    static let pointsValue: LocalizedStringKey = "points_value"

    static let settingsTitle: LocalizedStringKey = "settings_title"
    static let settingsNotifications: LocalizedStringKey = "settings_notifications"
    static let settingsLanguage: LocalizedStringKey = "settings_language"
    static let settingsFavorites: LocalizedStringKey = "settings_favorites"
    static let settingsOrderHistory: LocalizedStringKey = "settings_order_history"
    static let settingsHelp: LocalizedStringKey = "settings_help"
    static let settingsAbout: LocalizedStringKey = "settings_about"
    static let settingsLogout: LocalizedStringKey = "settings_logout"

    static let emptyOrdersTitle: LocalizedStringKey = "empty_orders_title"
    static let emptyOrdersSubtitle: LocalizedStringKey = "empty_orders_subtitle"
    static let errorTitle: LocalizedStringKey = "error_title"
    static let errorMessage: LocalizedStringKey = "error_message"
    static let retry: LocalizedStringKey = "retry"

    static let favoritesEmpty: LocalizedStringKey = "favorites_empty"
    static let includeCutlery: LocalizedStringKey = "include_cutlery"
    static let cancel: LocalizedStringKey = "cancel"
    static let back: LocalizedStringKey = "back"
    static let paymentMethodTitle: LocalizedStringKey = "payment_method_title"
    static let achievementFirstRescue: LocalizedStringKey = "achievement_first_rescue"
    static let achievementEcoHero: LocalizedStringKey = "achievement_eco_hero"
    static let achievementNightOwl: LocalizedStringKey = "achievement_night_owl"
    static let achievementAmbassador: LocalizedStringKey = "achievement_ambassador"
    static let resetMap: LocalizedStringKey = "reset_map"
    static let languageEnglish: LocalizedStringKey = "language_english"
    static let languageGeorgian: LocalizedStringKey = "language_georgian"
    static let languageEnglishShort: LocalizedStringKey = "language_english_short"
    static let languageGeorgianShort: LocalizedStringKey = "language_georgian_short"
    static let nextLevel: LocalizedStringKey = "next_level"
    static let ecoLevelTitle: LocalizedStringKey = "eco_level_title"
    static let impactWeightValue: LocalizedStringKey = "impact_weight_value"
    static let impactMoneyValue: LocalizedStringKey = "impact_money_value"
    static let impactMealsValue: LocalizedStringKey = "impact_meals_value"
    static let impactCo2Value: LocalizedStringKey = "impact_co2_value"
    static let cityKutaisi: LocalizedStringKey = "city_kutaisi"
}

extension LocalizedStringKey {
    func localizedString(bundle: Bundle = .main) -> String {
        let mirror = Mirror(reflecting: self)
        let arguments = mirror.children.first { $0.label == "key" }
        let key = arguments?.value as? String ?? ""
        return NSLocalizedString(key, bundle: bundle, comment: "")
    }
}

