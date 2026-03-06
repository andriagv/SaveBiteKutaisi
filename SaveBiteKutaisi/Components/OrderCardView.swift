//
//  OrderCardView.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import SwiftUI

struct OrderCardView: View {
    @EnvironmentObject private var model: AppModel
    let order: Order
    var isActive: Bool
    var onShowQR: () -> Void
    var onReorder: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .top, spacing: 12) {
                AsyncRestaurantImage(imageName: order.package.images.first ?? order.package.restaurant.imageName)
                    .frame(width: 72, height: 72)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                VStack(alignment: .leading, spacing: 6) {
                    Text(model.useGeorgianDetails ? order.package.restaurant.nameGeo : order.package.restaurant.name)
                        .font(.headline)
                    Text(model.useGeorgianDetails ? order.package.descriptionGeo : order.package.description)
                        .font(.subheadline)
                        .foregroundStyle(ThemeColor.textSecondary.color)
                    Text(orderStatusDescription)
                        .font(.caption)
                        .foregroundStyle(ThemeColor.textSecondary.color)
                }
                Spacer()
                StatusBadge(status: order.status)
            }

            Divider()

            HStack {
                Label("\(formattedDate(order.date))", systemImage: "calendar")
                Spacer()
                Label("\(order.package.salePrice)₾", systemImage: "larisign.circle")
            }
            .font(.caption)
            .foregroundStyle(ThemeColor.textSecondary.color)

            HStack(spacing: 12) {
                if isActive {
                    Button(L10n.showQRCode) {
                        onShowQR()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(ThemeColor.primary.color)

                    Button(L10n.support) {
                        // Support action placeholder
                    }
                    .buttonStyle(.bordered)
                    .tint(ThemeColor.textSecondary.color)
                } else {
                    Button(L10n.reorder) {
                        onReorder()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(ThemeColor.primary.color)

                    Button(L10n.leaveReview) {
                        // Review action placeholder
                    }
                    .buttonStyle(.borderless)
                    .foregroundColor(ThemeColor.primary.color)
                }
            }
        }
        .padding()
        .background(Theme.roundedCard())
    }

    private var orderStatusDescription: String {
        order.status.labelKey.localizedString()
    }

    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        formatter.locale = model.locale
        return formatter.string(from: date)
    }
}

struct StatusBadge: View {
    let status: OrderStatus

    var body: some View {
        Text(status.labelKey)
            .font(.caption.bold())
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(status.tintColor.color.opacity(0.12))
            .foregroundColor(status.tintColor.color)
            .clipShape(Capsule())
    }
}

#Preview {
    OrderCardView(order: MockData.activeOrders[0], isActive: true, onShowQR: {}, onReorder: {})
        .environmentObject(AppModel())
        .padding()
        .background(Color.gray.opacity(0.2))
}

