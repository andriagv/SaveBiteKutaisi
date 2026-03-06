//
//  MainTabView.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import SwiftUI

enum MainTab: Hashable {
    case home
    case browse
    case orders
    case profile

    var title: LocalizedStringKey {
        switch self {
        case .home: return L10n.homeTitle
        case .browse: return L10n.browseTitle
        case .orders: return L10n.ordersTitle
        case .profile: return L10n.profileTitle
        }
    }

    var systemImage: String {
        switch self {
        case .home: return "house.fill"
        case .browse: return "magnifyingglass.circle.fill"
        case .orders: return "shippingbox.circle.fill"
        case .profile: return "person.crop.circle.fill"
        }
    }
}

struct MainTabView: View {
    @EnvironmentObject private var model: AppModel
    @Binding var selection: MainTab

    var body: some View {
        TabView(selection: $selection) {
            HomeView()
                .tabItem {
                    Label(L10n.homeTitle, systemImage: MainTab.home.systemImage)
                }
                .tag(MainTab.home)

            BrowseView()
                .tabItem {
                    Label(L10n.browseTitle, systemImage: MainTab.browse.systemImage)
                }
                .tag(MainTab.browse)

            MyOrdersView()
                .tabItem {
                    Label(L10n.ordersTitle, systemImage: MainTab.orders.systemImage)
                }
                .badge(model.activeOrders.count)
                .tag(MainTab.orders)

            ProfileView()
                .tabItem {
                    Label(L10n.profileTitle, systemImage: MainTab.profile.systemImage)
                }
                .tag(MainTab.profile)
        }
        .accentColor(ThemeColor.primary.color)
    }
}

#Preview {
    MainTabView(selection: .constant(.home))
        .environmentObject(AppModel())
}


