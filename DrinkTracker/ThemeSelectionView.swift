//
//  ThemeSelectionView.swift
//  DrinkTracker
//
//  Created by David Harris on 26/02/2026.
//

import SwiftUI

struct ThemeSelectionView: View {

    @AppStorage("selectedTheme") private var selectedTheme: String?

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 50) {

                Text("Choose Your Energy")
                    .foregroundColor(.white)
                    .font(.largeTitle)
                    .bold()

                HStack(spacing: 40) {

                    Button {
                        selectedTheme = DrinkTheme.monster.rawValue
                    } label: {
                        Image("monster")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 150)
                            .shadow(color: .cyan, radius: 30)
                    }

                    Button {
                        selectedTheme = DrinkTheme.redbull.rawValue
                    } label: {
                        Image("redbull")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 150)
                            .shadow(color: .red, radius: 30)
                    }
                }
            }
        }
    }
}
