//
//  MyOrdersView.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import SwiftUI

enum OrdersSegment: String, CaseIterable, Identifiable {
    case active
    case past

    var id: String { rawValue }

    var title: LocalizedStringKey {
        switch self {
        case .active: return L10n.activeOrders
        case .past: return L10n.pastOrders
        }
    }
}

struct MyOrdersView: View {
    @EnvironmentObject private var model: AppModel
    @State private var selectedSegment: OrdersSegment = .active
    @State private var selectedOrder: Order?

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Picker("", selection: $selectedSegment) {
                    ForEach(OrdersSegment.allCases) { segment in
                        Text(segment.title).tag(segment)
                    }
                }
                .pickerStyle(.segmented)
                .tint(ThemeColor.primary.color)
                .padding(.top, 16)

                LazyVStack(spacing: 16) {
                    ForEach(currentOrders) { order in
                        OrderCardView(
                            order: order,
                            isActive: selectedSegment == .active,
                            onShowQR: {
                                selectedOrder = order
                            },
                            onReorder: {
                                model.startReservation(for: order.package)
                            }
                        )
                        .onTapGesture {
                            selectedOrder = order
                        }
                    }
                }

                if currentOrders.isEmpty {
                    emptyState
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 24)
        }
        .background(ThemeColor.background.color.ignoresSafeArea())
        .navigationTitle(L10n.ordersTitle)
        .sheet(item: $selectedOrder) { order in
            OrderDetailView(order: order)
                .environmentObject(model)
        }
    }

    private var currentOrders: [Order] {
        selectedSegment == .active ? model.activeOrders : model.pastOrders
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "takeoutbag.and.cup.and.straw")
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
        MyOrdersView()
            .environmentObject(AppModel())
    }
}

