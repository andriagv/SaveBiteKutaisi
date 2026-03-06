//
//  PackageDetailView.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import SwiftUI

struct PackageDetailView: View {
    @EnvironmentObject private var model: AppModel
    let package: FoodPackage
    @State private var isFavoriteAnimating = false
    @State private var selectedImageIndex = 0

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                carousel
                header
                detailsCard
                reviewsSection
            }
            .padding(.bottom, 120)
        }
        .safeAreaInset(edge: .bottom) {
            actionBar
                .background(.ultraThinMaterial)
                .shadow(radius: 10)
        }
        .background(ThemeColor.background.color.ignoresSafeArea())
        .navigationTitle(model.useGeorgianDetails ? package.restaurant.nameGeo : package.restaurant.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var carousel: some View {
        TabView(selection: $selectedImageIndex) {
            ForEach(Array(package.images.enumerated()), id: \.offset) { index, imageName in
                AsyncRestaurantImage(imageName: imageName)
                    .tag(index)
                    .frame(height: 280)
                    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                    .padding(.horizontal, 20)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .automatic))
        .frame(height: 300)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(model.useGeorgianDetails ? package.restaurant.nameGeo : package.restaurant.name)
                        .font(.title.bold())
                        .foregroundStyle(ThemeColor.textPrimary.color)

                    Label(String(format: "%.1f", package.restaurant.rating), systemImage: "star.fill")
                        .foregroundStyle(ThemeColor.accent.color)
                        .font(.callout.bold())
                }
                Spacer()
                Button {
                    model.toggleFavorite(package: package)
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.5)) {
                        isFavoriteAnimating.toggle()
                    }
                } label: {
                    Image(systemName: model.isFavorite(package) ? "heart.fill" : "heart")
                        .foregroundColor(.pink)
                        .font(.title2)
                        .padding(14)
                        .background(.ultraThinMaterial, in: Circle())
                        .scaleEffect(isFavoriteAnimating ? 1.2 : 1)
                }
            }

            HStack(spacing: 16) {
                infoTag(icon: "clock.fill", text: "\(package.pickupStart) - \(package.pickupEnd)")
                infoTag(icon: "mappin.circle.fill", text: String(format: L10n.distanceAway.localizedString(), String(format: "%.1f", package.restaurant.distance)))
                infoTag(icon: "shippingbox.fill", text: String(format: "%d %@", package.itemsLeft, L10n.itemsLeft.localizedString()))
            }
        }
        .padding(.horizontal, 20)
    }

    private func infoTag(icon: String, text: LocalizedStringKey) -> some View {
        Label(text, systemImage: icon)
            .font(.caption.bold())
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(ThemeColor.primary.color.opacity(0.12))
            .foregroundStyle(ThemeColor.primary.color)
            .clipShape(Capsule())
    }

    private func infoTag(icon: String, text: String) -> some View {
        Label {
            Text(text)
        } icon: {
            Image(systemName: icon)
        }
        .font(.caption.bold())
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(ThemeColor.primary.color.opacity(0.12))
        .foregroundStyle(ThemeColor.primary.color)
        .clipShape(Capsule())
    }

    private var detailsCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(model.useGeorgianDetails ? package.descriptionGeo : package.description)
                .font(.headline)
            Divider()

            VStack(alignment: .leading, spacing: 12) {
                detailRow(title: L10n.detailsWhatYouGet, items: package.whatYouMightGet)
                detailRow(title: L10n.detailsAllergens, items: package.allergens)
            }

            Divider()

            detailRow(title: L10n.detailsPickupAddress, value: model.useGeorgianDetails ? package.restaurant.addressGeo : package.restaurant.address)
            detailRow(title: L10n.detailsPickupTime, value: "\(package.pickupStart) - \(package.pickupEnd)")
        }
        .padding()
        .background(Theme.roundedCard())
        .padding(.horizontal, 20)
    }

    private func detailRow(title: LocalizedStringKey, items: [String]) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline.bold())
                .foregroundStyle(ThemeColor.textPrimary.color)
            FlowLayout(alignment: .leading, spacing: 8) {
                ForEach(items, id: \.self) { item in
                    Text(item)
                        .font(.caption)
                        .padding(.vertical, 6)
                        .padding(.horizontal, 12)
                        .background(ThemeColor.primary.color.opacity(0.12))
                        .foregroundStyle(ThemeColor.primary.color)
                        .clipShape(Capsule())
                }
            }
        }
    }

    private func detailRow(title: LocalizedStringKey, value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.subheadline.bold())
                .foregroundStyle(ThemeColor.textPrimary.color)
            Text(value)
                .font(.body)
                .foregroundStyle(ThemeColor.textSecondary.color)
        }
    }

    private var reviewsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(L10n.reviewsTitle)
                    .font(.headline)
                Spacer()
                Button(L10n.seeAllReviews) {}
                    .font(.caption.bold())
                    .foregroundStyle(ThemeColor.primary.color)
            }
            ForEach(package.reviews) { review in
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(review.author)
                            .font(.subheadline.bold())
                        Spacer()
                        HStack(spacing: 4) {
                            Image(systemName: "star.fill")
                                .foregroundColor(ThemeColor.accent.color)
                            Text(String(format: "%.1f", review.rating))
                                .font(.caption)
                                .foregroundStyle(ThemeColor.textSecondary.color)
                        }
                    }
                    Text(review.comment)
                        .font(.body)
                    Text(review.dateDescription)
                        .font(.caption)
                        .foregroundStyle(ThemeColor.textSecondary.color)
                }
                .padding()
                .background(Theme.roundedCard())
            }
        }
        .padding(.horizontal, 20)
    }

    private var actionBar: some View {
        HStack(spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text(L10n.reserveForPrice)
                    .font(.caption)
                    .foregroundStyle(ThemeColor.textSecondary.color)
                Text("\(package.salePrice)₾")
                    .font(.title2.bold())
                    .foregroundStyle(ThemeColor.primary.color)
            }
            Spacer()
            Button {
                model.startReservation(for: package)
            } label: {
                Text(L10n.reserveButton)
                    .font(.headline)
                    .frame(width: 180, height: Theme.buttonHeight)
                    .background(Theme.primaryGradient())
                    .foregroundColor(.white)
                    .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadius, style: .continuous))
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 16)
    }
}

struct FlowLayout: Layout {
    var alignment: HorizontalAlignment = .leading
    var spacing: CGFloat = 12

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? .infinity
        var currentX: CGFloat = 0
        var currentY: CGFloat = 0
        var maxHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(ProposedViewSize(width: maxWidth, height: .infinity))
            if currentX + size.width > maxWidth {
                currentX = 0
                currentY += maxHeight + spacing
                maxHeight = 0
            }
            maxHeight = max(maxHeight, size.height)
            currentX += size.width + spacing
        }

        return CGSize(width: maxWidth, height: currentY + maxHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var currentX: CGFloat = bounds.minX
        var currentY: CGFloat = bounds.minY
        var maxHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(ProposedViewSize(width: bounds.width, height: .infinity))
            if currentX + size.width > bounds.maxX {
                currentX = bounds.minX
                currentY += maxHeight + spacing
                maxHeight = 0
            }

            subview.place(at: CGPoint(x: currentX, y: currentY), proposal: ProposedViewSize(width: size.width, height: size.height))
            currentX += size.width + spacing
            maxHeight = max(maxHeight, size.height)
        }
    }
}

#Preview {
    NavigationStack {
        PackageDetailView(package: MockData.packages[0])
            .environmentObject(AppModel())
    }
}

