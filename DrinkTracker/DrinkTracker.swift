//
//  DrinkTracker.swift
//  DrinkTracker
//
//  Created by David Harris on 26/02/2026.
//

import Foundation
import SwiftData

@Model
final class DrinkEntry {

    var id: UUID
    var date: Date
    var quantity: Int
    var type: String
    var caffeineMg: Int

    init(
        date: Date = Date(),
        quantity: Int = 1,
        type: String,
        caffeineMg: Int
    ) {
        self.id = UUID()
        self.date = date
        self.quantity = quantity
        self.type = type
        self.caffeineMg = caffeineMg
    }
}
