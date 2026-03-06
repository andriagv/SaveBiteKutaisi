//
//  Theme.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import SwiftUI

enum ThemeColor: String {
    case primary = "PrimaryGreen"
    case secondary = "SecondaryGreen"
    case accent = "AccentOrange"
    case background = "Background"
    case card = "Card"
    case textPrimary = "TextPrimary"
    case textSecondary = "TextSecondary"
    case warning = "WarningOrange"

    var color: Color {
        Color(rawValue)
    }
}

enum Theme {
    static let cornerRadius: CGFloat = 16
    static let buttonHeight: CGFloat = 56

    static func roundedCard(background: Color = ThemeColor.card.color, shadow: Bool = true) -> some View {
        RoundedRectangle(cornerRadius: Theme.cornerRadius, style: .continuous)
            .fill(background)
            .shadow(color: .black.opacity(shadow ? 0.08 : 0), radius: 12, x: 0, y: 8)
    }

    static func primaryGradient() -> LinearGradient {
        LinearGradient(colors: [ThemeColor.primary.color, ThemeColor.secondary.color], startPoint: .topLeading, endPoint: .bottomTrailing)
    }

    static func ecoBackground() -> LinearGradient {
        LinearGradient(colors: [ThemeColor.background.color, ThemeColor.primary.color.opacity(0.08)], startPoint: .top, endPoint: .bottom)
    }
}


