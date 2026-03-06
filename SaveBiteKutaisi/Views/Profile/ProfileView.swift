//
//  ProfileView.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var model: AppModel
    @State private var notificationsEnabled: Bool = true
    @State private var showFavorites: Bool = false

    private let achievements: [AchievementBadge] = [
        AchievementBadge(titleKey: L10n.achievementFirstRescue, isUnlocked: true, icon: "leaf.fill"),
        AchievementBadge(titleKey: L10n.achievementEcoHero, isUnlocked: true, icon: "hands.sparkles.fill"),
        AchievementBadge(titleKey: L10n.achievementNightOwl, isUnlocked: false, icon: "moon.stars.fill"),
        AchievementBadge(titleKey: L10n.achievementAmbassador, isUnlocked: false, icon: "megaphone.fill")
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                ecoImpactCard
                pointsCard
                achievementsGrid
                settingsSection
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 24)
        }
        .background(ThemeColor.background.color.ignoresSafeArea())
        .navigationTitle(L10n.profileTitle)
        .sheet(isPresented: $showFavorites) {
            FavoritesView(restaurants: favoriteRestaurants)
                .environmentObject(model)
        }
    }

    private var ecoImpactCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(L10n.ecoImpactTitle)
                .font(.title3.bold())

            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Label(String(format: L10n.impactWeightValue.localizedString(), "12.5"), systemImage: "leaf")
                        .font(.headline)
                    Text(L10n.ecoImpactSubtitle)
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.8))
                }
                Spacer()
                ImpactRing(progress: 0.68)
                    .frame(width: 120, height: 120)
            }

            HStack(spacing: 16) {
                MetricView(icon: "larisign.circle.fill", title: L10n.ecoImpactMoney, value: String(format: L10n.impactMoneyValue.localizedString(), "45"))
                MetricView(icon: "fork.knife.circle.fill", title: L10n.ecoImpactMeals, value: String(format: L10n.impactMealsValue.localizedString(), "15"))
                MetricView(icon: "cloud.sun.rain.fill", title: L10n.ecoImpactCO2, value: String(format: L10n.impactCo2Value.localizedString(), "24"))
            }
        }
        .padding()
        .background(
            LinearGradient(colors: [ThemeColor.primary.color, ThemeColor.secondary.color], startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .foregroundColor(.white)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private var pointsCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(L10n.pointsTitle)
                .font(.headline)
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Text(String(format: L10n.pointsValue.localizedString(), 450))
                        .font(.largeTitle.bold())
                    Text(String(format: L10n.ecoLevelTitle.localizedString(), 3))
                        .font(.subheadline)
                        .foregroundStyle(ThemeColor.textSecondary.color)
                }
                Spacer()
            }
            ProgressView(value: 0.45)
                .tint(ThemeColor.primary.color)
        }
        .padding()
        .background(Theme.roundedCard())
    }

    private var achievementsGrid: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(L10n.achievementsTitle)
                .font(.headline)
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(achievements) { badge in
                    VStack(spacing: 10) {
                        Image(systemName: badge.icon)
                            .font(.title)
                            .foregroundColor(badge.isUnlocked ? ThemeColor.accent.color : ThemeColor.textSecondary.color)
                            .frame(width: 56, height: 56)
                            .background(
                                Circle()
                                    .fill(badge.isUnlocked ? ThemeColor.accent.color.opacity(0.2) : ThemeColor.card.color)
                            )
                        Text(badge.titleKey)
                            .font(.subheadline)
                            .multilineTextAlignment(.center)
                            .foregroundStyle(badge.isUnlocked ? ThemeColor.textPrimary.color : ThemeColor.textSecondary.color)
                    }
                    .padding()
                    .background(Theme.roundedCard())
                }
            }
        }
    }

    private var settingsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(L10n.settingsTitle)
                .font(.headline)

            settingsRow(icon: "bell.fill", title: L10n.settingsNotifications) {
                Toggle("", isOn: $notificationsEnabled)
                    .labelsHidden()
            }

            settingsRow(icon: "globe", title: L10n.settingsLanguage) {
                Button(model.useGeorgianDetails ? L10n.languageEnglish : L10n.languageGeorgian) {
                    model.toggleLocale()
                }
                .buttonStyle(.borderedProminent)
                .tint(ThemeColor.primary.color)
            }

            settingsRow(icon: "heart.circle.fill", title: L10n.settingsFavorites) {
                Button {
                    showFavorites.toggle()
                } label: {
                    Image(systemName: "chevron.right")
                        .foregroundStyle(ThemeColor.textSecondary.color)
                }
            }

            settingsRow(icon: "clock.arrow.circlepath", title: L10n.settingsOrderHistory) {
                Image(systemName: "chevron.right")
                    .foregroundStyle(ThemeColor.textSecondary.color)
            }

            settingsRow(icon: "questionmark.circle.fill", title: L10n.settingsHelp) {
                Image(systemName: "chevron.right")
                    .foregroundStyle(ThemeColor.textSecondary.color)
            }

            settingsRow(icon: "info.circle.fill", title: L10n.settingsAbout) {
                Image(systemName: "chevron.right")
                    .foregroundStyle(ThemeColor.textSecondary.color)
            }

            settingsRow(icon: "rectangle.portrait.and.arrow.right", title: L10n.settingsLogout) {
                Button(L10n.settingsLogout) {}
                    .foregroundStyle(.red)
            }
        }
        .padding()
        .background(Theme.roundedCard())
    }

    private func settingsRow<Accessory: View>(icon: String, title: LocalizedStringKey, @ViewBuilder accessory: () -> Accessory) -> some View {
        HStack {
            Label(title, systemImage: icon)
                .foregroundStyle(ThemeColor.textPrimary.color)
            Spacer()
            accessory()
        }
        .padding(12)
        .background(ThemeColor.card.color.opacity(0.6))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var favoriteRestaurants: [Restaurant] {
        model.restaurants.filter { model.favorites.contains($0.id) }
    }
}

struct AchievementBadge: Identifiable {
    let id = UUID()
    let titleKey: LocalizedStringKey
    let isUnlocked: Bool
    let icon: String
}

struct ImpactRing: View {
    var progress: Double

    var body: some View {
        ZStack {
            Circle()
                .stroke(lineWidth: 16)
                .opacity(0.2)
                .foregroundStyle(.white)
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    AngularGradient(colors: [.white, .yellow, .white], center: .center),
                    style: StrokeStyle(lineWidth: 16, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.spring(response: 1.0, dampingFraction: 0.6), value: progress)
            VStack {
                Text(String(format: "%.0f%%", progress * 100))
                    .font(.title.bold())
                Text(L10n.nextLevel)
                    .font(.caption)
            }
        }
    }
}

struct MetricView: View {
    let icon: String
    let title: LocalizedStringKey
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.white)
            Text(value)
                .font(.headline)
                .foregroundColor(.white)
            Text(title)
                .font(.caption)
                .foregroundColor(.white.opacity(0.8))
        }
    }
}

#Preview {
    NavigationStack {
        ProfileView()
            .environmentObject(AppModel())
    }
}

