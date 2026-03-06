//
//  OrderDetailView.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import SwiftUI

struct OrderDetailView: View, Identifiable {
    @EnvironmentObject private var model: AppModel
    let order: Order
    var id: String { order.id }
    @State private var countdown: String = "--:--:--"
    @State private var countdownTask: Task<Void, Never>?

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                QRCodeView(value: order.qrCodeValue)
                    .frame(width: 220, height: 220)
                    .padding()
                    .background(Theme.roundedCard())

                VStack(alignment: .leading, spacing: 16) {
                    infoRow(title: L10n.orderNumber, value: order.id)
                    infoRow(title: L10n.detailsPickupAddress, value: model.useGeorgianDetails ? order.package.restaurant.addressGeo : order.package.restaurant.address)
                    infoRow(title: L10n.detailsPickupTime, value: "\(order.package.pickupStart) - \(order.package.pickupEnd)")
                    infoRow(title: L10n.pickupCountdown, value: countdown)

                    Button {
                        // Mock directions tap
                    } label: {
                        Label(L10n.getDirections, systemImage: "arrow.triangle.turn.up.right.circle.fill")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(ThemeColor.primary.color)
                }
                .padding()
                .background(Theme.roundedCard())

                VStack(alignment: .leading, spacing: 12) {
                    Text(L10n.orderItems)
                        .font(.headline)
                    FlowLayout(alignment: .leading, spacing: 8) {
                        ForEach(order.package.whatYouMightGet, id: \.self) { item in
                            Text(item)
                                .font(.caption)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(ThemeColor.primary.color.opacity(0.12))
                                .clipShape(Capsule())
                        }
                    }
                    Divider()
                    HStack {
                        Text(L10n.total)
                            .font(.headline)
                        Spacer()
                        Text("\(order.package.salePrice)₾")
                            .font(.title3.bold())
                            .foregroundStyle(ThemeColor.primary.color)
                    }
                }
                .padding()
                .background(Theme.roundedCard())

                Button {
                    // Mock support
                } label: {
                    Label(L10n.support, systemImage: "lifepreserver")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .frame(height: Theme.buttonHeight)
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: Theme.cornerRadius, style: .continuous))
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 24)
        }
        .background(ThemeColor.background.color.ignoresSafeArea())
        .navigationTitle(model.useGeorgianDetails ? order.package.restaurant.nameGeo : order.package.restaurant.name)
        .navigationBarTitleDisplayMode(.inline)
        .task {
            startCountdown()
        }
        .onDisappear {
            countdownTask?.cancel()
        }
    }

    private func infoRow(title: LocalizedStringKey, value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundStyle(ThemeColor.textSecondary.color)
            Text(value)
                .font(.headline)
        }
    }

    private func startCountdown() {
        countdownTask?.cancel()
        guard let targetDate = pickupEndDate() else {
            countdown = "--:--:--"
            return
        }
        countdownTask = Task.detached { [targetDate] in
            let formatter = DateComponentsFormatter()
            formatter.allowedUnits = [.hour, .minute, .second]
            formatter.unitsStyle = .positional
            formatter.zeroFormattingBehavior = .pad

            while true {
                if Task.isCancelled { break }
                let remaining = max(targetDate.timeIntervalSinceNow, 0)
                let formatted = formatter.string(from: remaining) ?? "--:--:--"
                await MainActor.run {
                    countdown = formatted
                }
                if remaining <= 0 { break }
                try? await Task.sleep(nanoseconds: 1_000_000_000)
            }
        }
    }

    private func pickupEndDate() -> Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        formatter.locale = model.locale
        guard let time = formatter.date(from: order.package.pickupEnd) else { return nil }

        let calendar = Calendar.current
        let now = Date()
        let components = calendar.dateComponents([.year, .month, .day], from: now)
        var dateComponents = DateComponents()
        dateComponents.year = components.year
        dateComponents.month = components.month
        dateComponents.day = components.day
        let timeComponents = calendar.dateComponents([.hour, .minute], from: time)
        dateComponents.hour = timeComponents.hour
        dateComponents.minute = timeComponents.minute
        return calendar.date(from: dateComponents)
    }
}

#Preview {
    NavigationStack {
        OrderDetailView(order: MockData.activeOrders[0])
            .environmentObject(AppModel())
    }
}

