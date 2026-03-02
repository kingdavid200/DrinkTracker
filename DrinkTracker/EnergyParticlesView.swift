//
//  EnergyParticlesView.swift
//  DrinkTracker
//
//  Created by David Harris on 01/03/2026.
//


import SwiftUI

struct EnergyParticlesView: View {

    var accent: Color
    var intensity: Double

    @State private var animate = false

    var body: some View {
        ZStack {
            ForEach(0..<40, id: \.self) { i in
                Circle()
                    .fill(accent.opacity(0.15))
                    .frame(width: CGFloat.random(in: 6...20),
                           height: CGFloat.random(in: 6...20))
                    .blur(radius: 2)
                    .position(
                        x: CGFloat.random(in: 0...400),
                        y: animate
                        ? CGFloat.random(in: -100...800)
                        : CGFloat.random(in: 0...800)
                    )
                    .animation(
                        .linear(duration: Double.random(in: 4...8) / intensity)
                        .repeatForever(autoreverses: false),
                        value: animate
                    )
            }
        }
        .ignoresSafeArea()
        .onAppear {
            animate = true
        }
    }
}