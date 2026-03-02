//
//  DrinkTrackerApp.swift
//  DrinkTracker
//
//  Created by David Harris on 26/02/2026.
//

import SwiftUI
import SwiftData

@main
struct DrinkTrackerApp: App {

    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(for: DrinkEntry.self)
    }
}
