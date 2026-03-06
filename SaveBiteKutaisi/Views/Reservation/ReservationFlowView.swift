//
//  ReservationFlowView.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import SwiftUI

struct ReservationFlowView: View {
    @EnvironmentObject private var model: AppModel

    var body: some View {
        VStack(spacing: 20) {
            Capsule()
                .fill(Color.secondary.opacity(0.2))
                .frame(width: 48, height: 5)
                .padding(.top, 12)

            if let draft = model.reservationDraft {
                VStack(spacing: 16) {
                    stepIndicator
                    content(for: draft)
                }
                .padding(.horizontal, 20)
            }
        }
        .padding(.bottom, 24)
        .background(ThemeColor.background.color.ignoresSafeArea())
    }

    private var stepIndicator: some View {
        VStack(spacing: 12) {
            HStack {
                Text(L10n.orderSummary)
                    .font(.subheadline)
                    .foregroundStyle(ThemeColor.textSecondary.color)
                Spacer()
                if let draft = model.reservationDraft {
                    Text("\(draft.totalPrice)₾")
                        .font(.title3.bold())
                        .foregroundStyle(ThemeColor.primary.color)
                }
            }
            ProgressView(value: Double(model.reservationStep.rawValue + 1), total: Double(ReservationStep.allCases.count))
                .tint(ThemeColor.primary.color)
        }
    }

    @ViewBuilder
    private func content(for draft: ReservationDraft) -> some View {
        switch model.reservationStep {
        case .pickupMethod:
            pickupStep(draft)
        case .paymentMethod:
            paymentStep(draft)
        case .confirmation:
            confirmationStep(draft)
        }
    }

    private func pickupStep(_ draft: ReservationDraft) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(L10n.stepPickup)
                .font(.title2.bold())
            Text(L10n.pickupFreeText)
                .font(.subheadline)
                .foregroundStyle(ThemeColor.textSecondary.color)

            VStack(spacing: 16) {
                ForEach(PickupMethod.allCases) { method in
                    OptionCard(
                        title: method.titleKey,
                        subtitle: method.subtitleKey,
                        icon: method.iconName,
                        isSelected: draft.selectedPickup == method
                    ) {
                        model.reservationDraft?.selectedPickup = method
                    } footer: {
                        if method == .delivery {
                            deliveryProviders
                        }
                    }
                }
            }

            Spacer()

            actionButtons(previousDisabled: true, primaryTitle: L10n.stepPayment) {
                model.advanceReservation()
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var deliveryProviders: some View {
        HStack(spacing: 12) {
            ForEach(DeliveryProvider.allCases) { provider in
                Button {
                    model.reservationDraft?.selectedProvider = provider
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: provider.iconName)
                        Text(provider.displayName)
                    }
                    .font(.caption.bold())
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(model.reservationDraft?.selectedProvider == provider ? ThemeColor.primary.color.opacity(0.15) : ThemeColor.card.color)
                    .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.top, 8)
    }

    private func paymentStep(_ draft: ReservationDraft) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(L10n.stepPayment)
                .font(.title2.bold())
            Text(L10n.paymentCash)
                .font(.subheadline)
                .foregroundStyle(ThemeColor.textSecondary.color)

            VStack(spacing: 16) {
                ForEach(PaymentMethod.allCases.filter { draft.selectedPickup == .pickup || $0 != .cash }) { method in
                    OptionCard(
                        title: method.titleKey,
                        subtitle: nil,
                        icon: method.iconName,
                        isSelected: draft.selectedPayment == method
                    ) {
                        model.reservationDraft?.selectedPayment = method
                    }
                }
            }

            Spacer()

            actionButtons(previousDisabled: false, primaryTitle: L10n.stepConfirm) {
                model.advanceReservation()
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func confirmationStep(_ draft: ReservationDraft) -> some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(L10n.stepConfirm)
                .font(.title2.bold())
            summaryCard(draft)
            Toggle(isOn: Binding(get: { draft.includeCutlery }, set: { model.reservationDraft?.includeCutlery = $0 })) {
                Text(L10n.includeCutlery)
                    .foregroundStyle(ThemeColor.textSecondary.color)
            }
            .toggleStyle(SwitchToggleStyle(tint: ThemeColor.primary.color))

            Spacer()

            actionButtons(previousDisabled: false, primaryTitle: L10n.confirmReservation) {
                model.completeReservation()
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func summaryCard(_ draft: ReservationDraft) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(model.useGeorgianDetails ? draft.package.restaurant.nameGeo : draft.package.restaurant.name)
                    .font(.headline)
                Spacer()
                Text("\(draft.package.salePrice)₾")
                    .font(.headline)
            }
            Divider()
            summaryRow(title: L10n.pickupWindow, value: "\(draft.package.pickupStart) - \(draft.package.pickupEnd)")
            summaryRow(title: draft.selectedPickup == .pickup ? L10n.pickupSelf : L10n.pickupDelivery, value: draft.selectedPickup == .pickup ? L10n.pickupFreeText.localizedString() : "2₾")
            summaryRow(title: L10n.paymentMethodTitle, value: draft.selectedPayment.titleKey.localizedString())
            Divider()
            summaryRow(title: L10n.total, value: "\(draft.totalPrice)₾", emphasized: true)
        }
        .padding()
        .background(Theme.roundedCard())
    }

    private func summaryRow(title: LocalizedStringKey, value: String, emphasized: Bool = false) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(ThemeColor.textSecondary.color)
            Spacer()
            Text(value)
                .font(emphasized ? .headline.bold() : .subheadline.bold())
                .foregroundStyle(emphasized ? ThemeColor.primary.color : ThemeColor.textPrimary.color)
        }
    }

    @ViewBuilder
    private func actionButtons(previousDisabled: Bool, primaryTitle: LocalizedStringKey, primaryAction: @escaping () -> Void) -> some View {
        VStack(spacing: 12) {
            Button(primaryTitle) {
                primaryAction()
            }
            .buttonStyle(PrimaryButtonStyle())

            Button {
                if previousDisabled {
                    model.resetReservation()
                } else {
                    model.goBackReservation()
                }
            } label: {
                Text(previousDisabled ? L10n.cancel : L10n.back)
                    .font(.headline)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            .tint(ThemeColor.textSecondary.color)
            .opacity(previousDisabled ? 0.7 : 1)
        }
    }
}

struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .frame(maxWidth: .infinity)
            .frame(height: Theme.buttonHeight)
            .background(Theme.primaryGradient())
            .foregroundColor(.white)
            .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadius, style: .continuous))
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: configuration.isPressed)
    }
}

struct OptionCard<Footer: View>: View {
    let title: LocalizedStringKey
    let subtitle: LocalizedStringKey?
    let icon: String
    let isSelected: Bool
    var action: () -> Void
    @ViewBuilder var footer: Footer

    init(title: LocalizedStringKey, subtitle: LocalizedStringKey? = nil, icon: String, isSelected: Bool, action: @escaping () -> Void, @ViewBuilder footer: () -> Footer = { EmptyView() }) {
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
        self.isSelected = isSelected
        self.action = action
        self.footer = footer()
    }

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 12) {
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: icon)
                        .font(.title2)
                        .frame(width: 44, height: 44)
                        .background(ThemeColor.primary.color.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .foregroundStyle(ThemeColor.primary.color)
                    VStack(alignment: .leading, spacing: 6) {
                        Text(title)
                            .font(.headline)
                            .foregroundStyle(ThemeColor.textPrimary.color)
                        if let subtitle {
                            Text(subtitle)
                                .font(.subheadline)
                                .foregroundStyle(ThemeColor.textSecondary.color)
                        }
                    }
                    Spacer()
                    Image(systemName: isSelected ? "largecircle.fill.circle" : "circle")
                        .font(.title2)
                        .foregroundStyle(isSelected ? ThemeColor.primary.color : ThemeColor.textSecondary.color.opacity(0.4))
                }
                footer
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.roundedCard(background: isSelected ? ThemeColor.primary.color.opacity(0.12) : ThemeColor.card.color))
            .overlay(
                RoundedRectangle(cornerRadius: Theme.cornerRadius)
                    .stroke(isSelected ? ThemeColor.primary.color : Color.clear, lineWidth: 2)
            )
        }
        .buttonStyle(.plain)
        .animation(.spring(response: 0.4, dampingFraction: 0.8), value: isSelected)
    }
}

#Preview {
    ReservationFlowView()
        .environmentObject(AppModel())
}

