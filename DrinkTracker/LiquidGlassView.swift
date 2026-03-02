//
//  LiquidGlassView.swift
//  DrinkTracker
//
//  Created by David Harris on 01/03/2026.
//


import SwiftUI

struct LiquidGlassView: View {

    var accent: Color
    @State private var shineMove = false

    var body: some View {
        ZStack {

            // Frosted base
            RoundedRectangle(cornerRadius: 40)
                .fill(.ultraThinMaterial)
                .background(
                    RoundedRectangle(cornerRadius: 40)
                        .fill(Color.white.opacity(0.05))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 40)
                        .stroke(
                            LinearGradient(
                                colors: [
                                    accent.opacity(0.8),
                                    .white.opacity(0.6),
                                    accent.opacity(0.4)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1.5
                        )
                )
                .shadow(color: accent.opacity(0.4), radius: 20)
                .shadow(color: .black.opacity(0.6), radius: 30)

            // Moving shine sweep
            LinearGradient(
                colors: [
                    .white.opacity(0.0),
                    .white.opacity(0.25),
                    .white.opacity(0.0)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .rotationEffect(.degrees(25))
            .offset(x: shineMove ? 300 : -300)
            .animation(.linear(duration: 3).repeatForever(autoreverses: false), value: shineMove)
        }
        .onAppear {
            shineMove = true
        }
    }
}