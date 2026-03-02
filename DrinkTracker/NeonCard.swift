//
//  NeonCard.swift
//  DrinkTracker
//
//  Created by David Harris on 26/02/2026.
//

import SwiftUI

struct NeonCard: View {

    var title: String
    var glowColor: Color
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                RoundedRectangle(cornerRadius: 25)
                    .fill(Color.black)
                    .frame(width: 160, height: 220)
                    .overlay(
                        RoundedRectangle(cornerRadius: 25)
                            .stroke(glowColor, lineWidth: 2)
                            .shadow(color: glowColor, radius: 20)
                    )

                Text(title)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .bold()
            }
        }
    }
}
