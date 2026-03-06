//
//  ContentView.swift
//  SaveBiteKutaisi
//
//  Created by Apple on 13.11.25.
//

import SwiftUI

struct RootView: View {
    @EnvironmentObject private var model: AppModel
    @State private var selection: MainTab = .home

    var body: some View {
        NavigationStack {
            MainTabView(selection: $selection)
                .navigationBarTitleDisplayMode(.inline)
                .toolbarBackground(.visible, for: .navigationBar)
                .toolbarBackground(ThemeColor.background.color, for: .navigationBar)
                .navigationDestination(item: $model.selectedPackage) { package in
                    PackageDetailView(package: package)
                        .environmentObject(model)
                }
        }
        .sheet(item: $model.reservationDraft) { _ in
            ReservationFlowView()
                .environmentObject(model)
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
        .sheet(isPresented: $model.showReservationSuccess) {
            ReservationSuccessView()
                .environmentObject(model)
                .presentationDetents([.fraction(0.65)])
                .presentationDragIndicator(.hidden)
        }
    }
}

#Preview {
    RootView()
        .environmentObject(AppModel())
}
