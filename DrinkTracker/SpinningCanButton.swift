//
//  SpinningCanButton.swift
//  DrinkTracker
//
//  Created by David Harris on 26/02/2026.
//

import SwiftUI

struct SpinningCanButton: View {

    var theme: DrinkTheme
    var accentColor: Color
    var action: () -> Void

    @State private var rotation: Double = 0
    @State private var isSpinning = false

    var imageName: String {
        theme == .monster ? "monster" : "redbull"
    }

    var body: some View {
        Button {
            action()

            withAnimation(.easeInOut(duration: 0.6)) {
                rotation += 360
            }

            let generator = UIImpactFeedbackGenerator(style: .medium)
            generator.impactOccurred()

        } label: {
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 150)
                .rotationEffect(.degrees(rotation))
                .shadow(color: accentColor, radius: 30)
        }
    }
}
