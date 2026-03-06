//
//  SharedComponents.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import SwiftUI
import UIKit

struct AsyncRestaurantImage: View {
    let imageName: String

    var body: some View {
        if let uiImage = UIImage(named: imageName) {
            Image(uiImage: uiImage)
                .resizable()
                .scaledToFill()
                .transition(.opacity.animation(.easeInOut(duration: 0.3)))
        } else {
            ZStack {
                Theme.primaryGradient()
                Image(systemName: "fork.knife")
                    .font(.title)
                    .foregroundColor(.white)
                    .shadow(radius: 4)
            }
            .transition(.opacity.animation(.easeInOut(duration: 0.3)))
        }
    }
}

struct FavoriteButton: View {
    var isFavorite: Bool
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: isFavorite ? "heart.fill" : "heart")
                .font(.title3)
                .foregroundColor(isFavorite ? .pink : ThemeColor.textSecondary.color)
                .padding(10)
                .background(.ultraThinMaterial, in: Circle())
        }
        .buttonStyle(.plain)
        .animation(.spring(response: 0.4, dampingFraction: 0.7), value: isFavorite)
    }
}

struct ScaledButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: configuration.isPressed)
    }
}


