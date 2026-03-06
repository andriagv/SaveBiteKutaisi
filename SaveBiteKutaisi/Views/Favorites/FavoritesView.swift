//
//  FavoritesView.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject private var model: AppModel
    let restaurants: [Restaurant]
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Group {
                if restaurants.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "heart")
                            .font(.largeTitle)
                            .foregroundColor(ThemeColor.primary.color)
                        Text(L10n.favoritesEmpty)
                            .font(.headline)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                } else {
                    ScrollView {
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                            ForEach(restaurants) { restaurant in
                                favoriteCard(for: restaurant)
                            }
                        }
                        .padding()
                    }
                }
            }
            .background(ThemeColor.background.color.ignoresSafeArea())
            .navigationTitle(L10n.favoritesTitle)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(L10n.cancel) {
                        dismiss()
                    }
                }
            }
        }
    }

    private func favoriteCard(for restaurant: Restaurant) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            AsyncRestaurantImage(imageName: restaurant.imageName)
                .frame(height: 120)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            Text(model.useGeorgianDetails ? restaurant.nameGeo : restaurant.name)
                .font(.headline)
            Text(restaurant.category.displayNameKey)
                .font(.caption)
                .foregroundStyle(ThemeColor.textSecondary.color)
            Button(L10n.reserveButton) {
                if let package = model.packages.first(where: { $0.restaurant.id == restaurant.id }) {
                    model.showDetails(for: package)
                    dismiss()
                }
            }
            .buttonStyle(.borderedProminent)
            .tint(ThemeColor.primary.color)
        }
        .padding()
        .background(Theme.roundedCard())
    }
}

#Preview {
    FavoritesView(restaurants: MockData.restaurants)
        .environmentObject(AppModel())
}


