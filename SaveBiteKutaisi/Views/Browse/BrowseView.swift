//
//  BrowseView.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import SwiftUI

struct BrowseView: View {
    @EnvironmentObject private var model: AppModel

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                filterSection
                sortSection
                listSection
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 24)
        }
        .background(ThemeColor.background.color.ignoresSafeArea())
        .navigationTitle(L10n.browseTitle)
        .refreshable {
            await model.refreshBrowse()
        }
        .task {
            if model.filteredPackages.isEmpty {
                model.applyFilters()
            }
        }
    }

    private var filterSection: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(L10n.filterDistance)
                .font(.headline)
            VStack(alignment: .leading, spacing: 8) {
                Slider(value: $model.browseFilters.distance, in: 0...5, step: 0.1)
                    .tint(ThemeColor.primary.color)
                Text(String(format: "%.1f km", model.browseFilters.distance))
                    .font(.caption)
                    .foregroundStyle(ThemeColor.textSecondary.color)
            }

            Text(L10n.filterPrice)
                .font(.headline)
            VStack(alignment: .leading, spacing: 8) {
                Slider(value: $model.browseFilters.price, in: 0...20, step: 1)
                    .tint(ThemeColor.accent.color)
                Text("\(Int(model.browseFilters.price))₾")
                    .font(.caption)
                    .foregroundStyle(ThemeColor.textSecondary.color)
            }

            Text(L10n.filterCategory)
                .font(.headline)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(RestaurantCategory.allCases) { category in
                        Button {
                            withAnimation(.spring()) {
                                model.browseFilters.category = category
                                model.applyFilters()
                            }
                        } label: {
                            let isSelected = model.browseFilters.category == category
                            Text(category.displayNameKey)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 10)
                                .background(isSelected ? ThemeColor.primary.color.opacity(0.2) : .clear)
                                .overlay(
                                    Capsule()
                                        .stroke(isSelected ? ThemeColor.primary.color : ThemeColor.textSecondary.color.opacity(0.2), lineWidth: 1)
                                )
                                .foregroundStyle(isSelected ? ThemeColor.primary.color : ThemeColor.textSecondary.color)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .padding()
        .background(Theme.roundedCard())
    }

    private var sortSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(L10n.filterSort)
                .font(.headline)
            Picker("", selection: $model.browseSort) {
                ForEach(BrowseSort.allCases) { sort in
                    Text(sort.labelKey).tag(sort)
                }
            }
            .pickerStyle(.segmented)
            .tint(ThemeColor.primary.color)
        }
        .padding()
        .background(Theme.roundedCard())
    }

    private var listSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            if model.showSkeleton {
                ForEach(0..<3, id: \.self) { _ in
                    SkeletonView()
                }
            } else if model.filteredPackages.isEmpty {
                emptyState
            } else {
                LazyVStack(spacing: 16) {
                    ForEach(model.filteredPackages) { package in
                        DealCardView(package: package) {
                            model.showDetails(for: package)
                        }
                    }
                }
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "leaf")
                .font(.largeTitle)
                .foregroundColor(ThemeColor.primary.color)
            Text(L10n.emptyOrdersTitle)
                .font(.title3.bold())
            Text(L10n.emptyOrdersSubtitle)
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .foregroundStyle(ThemeColor.textSecondary.color)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
        .background(Theme.roundedCard(background: ThemeColor.card.color.opacity(0.6)))
    }
}

#Preview {
    NavigationStack {
        BrowseView()
            .environmentObject(AppModel())
    }
}


