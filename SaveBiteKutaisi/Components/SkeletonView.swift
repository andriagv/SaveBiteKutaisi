//
//  SkeletonView.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import SwiftUI

struct SkeletonView: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 12, style: .continuous)
            .fill(LinearGradient(colors: [ThemeColor.card.color.opacity(0.7), ThemeColor.card.color.opacity(0.3), ThemeColor.card.color.opacity(0.7)], startPoint: .leading, endPoint: .trailing))
            .frame(height: 140)
            .shimmering()
    }
}

struct ShimmerModifier: ViewModifier {
    @State private var phase: CGFloat = 0

    func body(content: Content) -> some View {
        content
            .overlay {
                Rectangle()
                    .fill(
                        LinearGradient(colors: [.white.opacity(0.0), .white.opacity(0.5), .white.opacity(0.0)],
                                       startPoint: .leading,
                                       endPoint: .trailing)
                    )
                    .rotationEffect(.degrees(20))
                    .offset(x: phase)
            }
            .onAppear {
                withAnimation(.linear(duration: 1.5).repeatForever(autoreverses: false)) {
                    phase = 600
                }
            }
    }
}

extension View {
    func shimmering() -> some View {
        modifier(ShimmerModifier())
    }
}


