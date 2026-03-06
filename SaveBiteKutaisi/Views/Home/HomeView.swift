//
//  HomeView.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import SwiftUI
import MapKit

struct HomeView: View {
    @EnvironmentObject private var model: AppModel
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 42.2679, longitude: 42.7168),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    @State private var selectedRestaurant: Restaurant?
    @Namespace private var animation

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 24) {
                mapSection
                dealsSection
            }
            .padding(.vertical, 24)
        }
        .padding(.horizontal, 20)
        .background(ThemeColor.background.color.ignoresSafeArea())
        .navigationTitle(L10n.homeTitle)
    }

    private var mapSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(L10n.cityKutaisi)
                    .font(.title2.bold())
                Spacer()
                Toggle(L10n.mapListToggle, isOn: $model.isShowingListOnMap)
                    .toggleStyle(.switch)
                    .tint(ThemeColor.primary.color)
            }

            ZStack(alignment: .topTrailing) {
                Map(coordinateRegion: $region, interactionModes: .all, showsUserLocation: false, annotationItems: model.mapAnnotations) { restaurant in
                    MapAnnotation(coordinate: restaurant.location.coordinate) {
                        Button {
                            withAnimation(.spring()) {
                                selectedRestaurant = restaurant
                            }
                        } label: {
                            VStack(spacing: 4) {
                                Text(model.useGeorgianDetails ? restaurant.nameGeo : restaurant.name)
                                    .font(.caption2.bold())
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(.ultraThinMaterial, in: Capsule())
                                Image(systemName: selectedRestaurant?.id == restaurant.id ? "mappin.circle.fill" : "mappin")
                                    .font(.title2)
                                    .foregroundColor(selectedRestaurant?.id == restaurant.id ? ThemeColor.primary.color : ThemeColor.accent.color)
                                    .scaleEffect(selectedRestaurant?.id == restaurant.id ? 1.2 : 1)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
                .frame(height: 220)
                .clipShape(RoundedRectangle(cornerRadius: 24))
                .overlay {
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(.white.opacity(0.3), lineWidth: 1)
                }
                .shadow(color: .black.opacity(0.1), radius: 12, x: 0, y: 10)

                Button {
                    withAnimation(.spring()) {
                        region.center = CLLocationCoordinate2D(latitude: 42.2679, longitude: 42.7168)
                        selectedRestaurant = nil
                    }
                } label: {
                    Label(L10n.resetMap, systemImage: "arrow.clockwise")
                        .font(.caption.bold())
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(.ultraThinMaterial, in: Capsule())
                }
                .padding(12)

                if let restaurant = selectedRestaurant,
                   let package = model.packages.first(where: { $0.restaurant.id == restaurant.id }) {
                    MapPreviewCard(package: package) {
                        withAnimation(.spring()) {
                            model.showDetails(for: package)
                        }
                    }
                    .padding()
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .frame(maxHeight: .infinity, alignment: .bottom)
                }
            }

            if model.isShowingListOnMap {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        ForEach(model.packages) { package in
                            DealCardView(package: package, showDistance: true) {
                                model.showDetails(for: package)
                                selectedRestaurant = package.restaurant
                            }
                            .frame(width: 280)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
        }
    }

    private var dealsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(L10n.nearbyDeals)
                    .font(.title2.bold())
                Spacer()
                Button {
                    model.toggleLocale()
                } label: {
                    Label(model.useGeorgianDetails ? L10n.languageEnglishShort : L10n.languageGeorgianShort, systemImage: "globe")
                        .labelStyle(.titleAndIcon)
                        .font(.caption.bold())
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(.ultraThinMaterial, in: Capsule())
                }
                .buttonStyle(.plain)
            }

            LazyVStack(spacing: 16) {
                ForEach(model.packages) { package in
                    DealCardView(package: package) {
                        model.showDetails(for: package)
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        HomeView()
            .environmentObject(AppModel())
    }
}

struct MapPreviewCard: View {
    @EnvironmentObject private var model: AppModel
    let package: FoodPackage
    var onReserve: () -> Void

    init(package: FoodPackage, onReserve: @escaping () -> Void) {
        self.package = package
        self.onReserve = onReserve
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                AsyncRestaurantImage(imageName: package.images.first ?? package.restaurant.imageName)
                    .frame(width: 60, height: 60)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                VStack(alignment: .leading, spacing: 4) {
                    Text(model.useGeorgianDetails ? package.restaurant.nameGeo : package.restaurant.name)
                        .font(.headline)
                    Text(model.useGeorgianDetails ? package.descriptionGeo : package.description)
                        .font(.caption)
                        .foregroundStyle(ThemeColor.textSecondary.color)
                }
                Spacer()
                if package.itemsLeft > 0 {
                    StatusBadge(status: .ready)
                } else {
                    Text(L10n.soldOut)
                        .font(.caption.bold())
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(ThemeColor.accent.color.opacity(0.15))
                        .foregroundStyle(ThemeColor.accent.color)
                        .clipShape(Capsule())
                }
            }
            HStack {
                Text("\(package.salePrice)₾")
                    .font(.title3.bold())
                    .foregroundStyle(ThemeColor.primary.color)
                Spacer()
                Button(L10n.reserveButton) {
                    model.startReservation(for: package)
                    onReserve()
                }
                .buttonStyle(.borderedProminent)
                .tint(ThemeColor.primary.color)
            }
        }
        .padding()
        .background(Theme.roundedCard())
    }
}

