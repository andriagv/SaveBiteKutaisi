//
//  ReservationSuccessView.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import SwiftUI
import CoreImage.CIFilterBuiltins

struct ReservationSuccessView: View {
    @EnvironmentObject private var model: AppModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 24) {
            ConfettiView()
                .frame(height: 120)

            Image(systemName: "checkmark.seal.fill")
                .foregroundColor(ThemeColor.primary.color)
                .font(.system(size: 64))

            Text(L10n.successTitle)
                .font(.title.bold())
                .multilineTextAlignment(.center)

            Text(L10n.successSubtitle)
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .foregroundStyle(ThemeColor.textSecondary.color)
                .padding(.horizontal, 24)

            if let latest = model.activeOrders.first {
                QRCodeView(value: latest.qrCodeValue)
                    .frame(width: 160, height: 160)
                    .padding()
                    .background(Theme.roundedCard())
            }

            Button(L10n.viewMyOrders) {
                model.showReservationSuccess = false
                dismiss()
            }
            .buttonStyle(PrimaryButtonStyle())
            .padding(.horizontal, 20)

            Spacer()
        }
        .padding(.top, 12)
        .background(ThemeColor.background.color.ignoresSafeArea())
        .onDisappear {
            model.showReservationSuccess = false
        }
    }
}

struct ConfettiView: View {
    let colors = [ThemeColor.primary.color, ThemeColor.secondary.color, ThemeColor.accent.color, .white]

    var body: some View {
        GeometryReader { proxy in
            TimelineView(.animation) { timeline in
                Canvas { context, size in
                    let time = timeline.date.timeIntervalSinceReferenceDate
                    for index in 0..<40 {
                        var contextCopy = context
                        let x = Double(index) / 40.0 * size.width + sin(time + Double(index)) * 20
                        let y = (time.truncatingRemainder(dividingBy: 5) * 80 + Double(index) * 10).truncatingRemainder(dividingBy: size.height + 40)
                        let rect = CGRect(x: x, y: y, width: 8, height: 18)
                        contextCopy.opacity = 0.9
                        contextCopy.fill(Path(roundedRect: rect, cornerRadius: 4), with: .color(colors[index % colors.count]))
                    }
                }
            }
        }
    }
}

struct QRCodeView: View {
    let value: String
    private let context = CIContext()
    private let filter = CIFilter.qrCodeGenerator()

    var body: some View {
        if let image = generateQRCode(from: value) {
            Image(uiImage: image)
                .interpolation(.none)
                .resizable()
                .scaledToFit()
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        } else {
            Image(systemName: "qrcode")
                .resizable()
                .scaledToFit()
                .padding()
        }
    }

    private func generateQRCode(from string: String) -> UIImage? {
        filter.setValue(Data(string.utf8), forKey: "inputMessage")
        if let output = filter.outputImage {
            if let cgImage = context.createCGImage(output.transformed(by: CGAffineTransform(scaleX: 10, y: 10)), from: output.extent) {
                return UIImage(cgImage: cgImage)
            }
        }
        return nil
    }
}

#Preview {
    ReservationSuccessView()
        .environmentObject(AppModel())
}

