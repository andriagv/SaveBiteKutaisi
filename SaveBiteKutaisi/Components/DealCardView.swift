//
//  DealCardView.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import SwiftUI

struct DealCardView: View {
    @EnvironmentObject private var model: AppModel
    let package: FoodPackage
    var showDistance: Bool = true
    var showReserveButton: Bool = true
    var onTap: (() -> Void)?

    var body: some View {
        Button(action: {
            onTap?()
        }) {
            VStack(alignment: .leading, spacing: 12) {
                header
                pricing
                meta
                if showReserveButton {
                    reserveButton
                }
            }
            .padding()
            .background(Theme.roundedCard())
            .overlay(alignment: .topTrailing) {
                FavoriteButton(isFavorite: model.isFavorite(package)) {
                    model.toggleFavorite(package: package)
                }
                .padding(12)
            }
        }
        .buttonStyle(ScaledButtonStyle())
    }

    private var header: some View {
        HStack(alignment: .top, spacing: 12) {
            AsyncRestaurantImage(imageName: package.images.first ?? package.restaurant.imageName)
                .frame(width: 72, height: 72)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

            VStack(alignment: .leading, spacing: 4) {
                Text(model.useGeorgianDetails ? package.restaurant.nameGeo : package.restaurant.name)
                    .font(.headline)
                    .foregroundStyle(ThemeColor.textPrimary.color)

                Text(model.useGeorgianDetails ? package.descriptionGeo : package.description)
                    .font(.subheadline)
                    .foregroundStyle(ThemeColor.textSecondary.color)
                    .lineLimit(2)

                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundColor(ThemeColor.accent.color)
                        .font(.caption)
                    Text(String(format: "%.1f", package.restaurant.rating))
                        .font(.caption)
                        .foregroundStyle(ThemeColor.textSecondary.color)
                }
            }
            Spacer()
        }
    }

    private var pricing: some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Text("~\(package.originalPrice)₾")
                .font(.subheadline)
                .foregroundStyle(ThemeColor.textSecondary.color)
                .strikethrough()

            Text("\(package.salePrice)₾")
                .font(.title3.bold())
                .foregroundStyle(ThemeColor.primary.color)

            Spacer()
        }
    }

    private var meta: some View {
        HStack {
            if showDistance {
                Label {
                    Text(String(format: L10n.distanceAway.localizedString(), String(format: "%.1f", package.restaurant.distance)))
                } icon: {
                    Image(systemName: "location")
                }
            }

            Label {
                Text("\(package.pickupStart) - \(package.pickupEnd)")
            } icon: {
                Image(systemName: "clock")
            }

            Label {
                (Text("\(package.itemsLeft) ") + Text(L10n.itemsLeft))
            } icon: {
                Image(systemName: "shippingbox")
            }
        }
        .font(.caption)
        .foregroundStyle(ThemeColor.textSecondary.color)
    }

    private var reserveButton: some View {
        Button {
            model.startReservation(for: package)
            onTap?()
        } label: {
            Text(L10n.reserveButton)
                .font(.headline)
                .frame(maxWidth: .infinity)
                .frame(height: Theme.buttonHeight)
                .background(Theme.primaryGradient())
                .foregroundColor(.white)
                .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .padding(.top, 8)
    }
}

struct DealCardView_Previews: PreviewProvider {
    static var previews: some View {
        DealCardView(package: MockData.packages[0])
            .environmentObject(AppModel())
            .padding()
            .background(Color.gray.opacity(0.1))
    }
}

