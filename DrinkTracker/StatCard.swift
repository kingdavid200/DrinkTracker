//
//  StatCard.swift
//  DrinkTracker
//
//  Created by David Harris on 26/02/2026.
//

import SwiftUI

struct StatCard: View {

    var title: String
    var value: Int
    var color: Color

    var body: some View {
        VStack(spacing: 8) {

            Text(title)
                .foregroundColor(.white.opacity(0.6))
                .font(.caption)

            Text("\(value)")
                .foregroundColor(color)
                .font(.title2)
                .bold()
                .shadow(color: color, radius: 10)
        }
        .frame(width: 120, height: 80)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.black.opacity(0.6))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(color.opacity(0.6), lineWidth: 1.5)
                )
                .shadow(color: color.opacity(0.4), radius: 15)
        )
    }
}
