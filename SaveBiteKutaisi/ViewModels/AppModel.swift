//
//  AppModel.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class AppModel: ObservableObject {
    @Published var restaurants: [Restaurant]
    @Published var packages: [FoodPackage]
    @Published var activeOrders: [Order]
    @Published var pastOrders: [Order]

    @Published private(set) var filteredPackages: [FoodPackage] = []

    @Published var favorites: Set<UUID> = []
    @Published var selectedPackage: FoodPackage?
    @Published var isShowingListOnMap: Bool = false
    @Published var isBrowseLoading: Bool = false
    @Published var browseFilters: BrowseFilters = .default
    @Published var browseSort: BrowseSort = .distance
    @Published var showSkeleton: Bool = false

    @Published var reservationDraft: ReservationDraft?
    @Published var reservationStep: ReservationStep = .pickupMethod
    @Published var showReservationSuccess: Bool = false

    @Published var locale: Locale = Locale(identifier: "en")
    @Published var useGeorgianDetails: Bool = false

    private var cancellables = Set<AnyCancellable>()

    init(restaurants: [Restaurant] = MockData.restaurants, packages: [FoodPackage] = MockData.packages, activeOrders: [Order] = MockData.activeOrders, pastOrders: [Order] = MockData.pastOrders) {
        self.restaurants = restaurants
        self.packages = packages
        self.activeOrders = activeOrders
        self.pastOrders = pastOrders
        applyFilters()

        $browseFilters
            .combineLatest($browseSort)
            .dropFirst()
            .sink { [weak self] _, _ in
                Task { await self?.refreshBrowse() }
            }
            .store(in: &cancellables)
    }

    var mapAnnotations: [Restaurant] {
        restaurants
    }

    func toggleFavorite(package: FoodPackage) {
        if favorites.contains(package.restaurant.id) {
            favorites.remove(package.restaurant.id)
        } else {
            favorites.insert(package.restaurant.id)
        }
    }

    func isFavorite(_ package: FoodPackage) -> Bool {
        favorites.contains(package.restaurant.id)
    }

    func applyFilters() {
        let filtered = packages.filter { package in
            let matchesDistance = package.restaurant.distance <= browseFilters.distance
            let matchesPrice = Double(package.salePrice) <= browseFilters.price
            let matchesCategory = browseFilters.category == .all || package.restaurant.category == browseFilters.category
            return matchesDistance && matchesPrice && matchesCategory
        }

        switch browseSort {
        case .distance:
            filteredPackages = filtered.sorted { $0.restaurant.distance < $1.restaurant.distance }
        case .price:
            filteredPackages = filtered.sorted { $0.salePrice < $1.salePrice }
        case .rating:
            filteredPackages = filtered.sorted { $0.restaurant.rating > $1.restaurant.rating }
        }
    }

    func refreshBrowse() async {
        guard !isBrowseLoading else { return }
        isBrowseLoading = true
        showSkeleton = true

        try? await Task.sleep(nanoseconds: 1_000_000_000)

        applyFilters()
        isBrowseLoading = false

        withAnimation(.easeOut(duration: 0.4)) {
            showSkeleton = false
        }
    }

    func startReservation(for package: FoodPackage) {
        withAnimation(.spring()) {
            reservationDraft = ReservationDraft(package: package)
            reservationStep = .pickupMethod
            showReservationSuccess = false
        }
    }

    func showDetails(for package: FoodPackage) {
        withAnimation(.easeInOut) {
            selectedPackage = package
        }
    }

    func dismissDetails() {
        withAnimation(.easeInOut) {
            selectedPackage = nil
        }
    }

    func advanceReservation() {
        guard let currentStep = ReservationStep(rawValue: reservationStep.rawValue + 1) else {
            completeReservation()
            return
        }
        withAnimation(.spring()) {
            reservationStep = currentStep
        }
    }

    func goBackReservation() {
        guard let currentStep = ReservationStep(rawValue: reservationStep.rawValue - 1) else { return }
        withAnimation(.spring()) {
            reservationStep = currentStep
        }
    }

    func completeReservation() {
        guard var draft = reservationDraft else { return }
        let newOrder = Order(
            id: "SAV-\(Int.random(in: 5000...9999))",
            package: draft.package,
            date: Date(),
            status: draft.selectedPickup == .delivery ? .inTransit : .ready,
            pickupMethod: draft.selectedPickup,
            qrCodeValue: "QR-\(UUID().uuidString.prefix(8))",
            deliveryProvider: draft.selectedPickup == .delivery ? draft.selectedProvider : nil
        )
        activeOrders.insert(newOrder, at: 0)
        if let index = packages.firstIndex(where: { $0.id == draft.package.id }) {
            let updated = packages[index]
            let newItems = max(updated.itemsLeft - 1, 0)
            let newPackage = FoodPackage(
                id: updated.id,
                restaurant: updated.restaurant,
                description: updated.description,
                descriptionGeo: updated.descriptionGeo,
                originalPrice: updated.originalPrice,
                salePrice: updated.salePrice,
                pickupStart: updated.pickupStart,
                pickupEnd: updated.pickupEnd,
                itemsLeft: newItems,
                images: updated.images,
                allergens: updated.allergens,
                whatYouMightGet: updated.whatYouMightGet,
                reviews: updated.reviews
            )
            packages[index] = newPackage
        }
        applyFilters()
        withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
            reservationDraft = nil
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                self.showReservationSuccess = true
            }
        }
    }

    func resetReservation() {
        withAnimation(.spring()) {
            reservationDraft = nil
            reservationStep = .pickupMethod
            showReservationSuccess = false
        }
    }

    func toggleLocale() {
        useGeorgianDetails.toggle()
        locale = Locale(identifier: useGeorgianDetails ? "ka" : "en")
    }
}

struct BrowseFilters {
    var distance: Double
    var price: Double
    var category: RestaurantCategory

    static let `default` = BrowseFilters(distance: 5, price: 20, category: .all)
}

enum BrowseSort: String, CaseIterable, Identifiable {
    case distance
    case price
    case rating

    var id: String { rawValue }

    var labelKey: LocalizedStringKey {
        switch self {
        case .distance: return L10n.sortDistance
        case .price: return L10n.sortPrice
        case .rating: return L10n.sortRating
        }
    }
}

