//
//  RootView.swift
//  DrinkTracker
//
//  Created by David Harris on 26/02/2026.
//

import SwiftUI

enum DrinkTheme: String {
    case monster
    case redbull
}

struct RootView: View {

    @AppStorage("selectedTheme") private var selectedTheme: String?

    var body: some View {
        if let theme = selectedTheme {
            DashboardView(theme: DrinkTheme(rawValue: theme)!)
        } else {
            ThemeSelectionView()
        }
    }
}
