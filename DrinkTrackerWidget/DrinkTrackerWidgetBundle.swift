//
//  DrinkTrackerWidgetBundle.swift
//  DrinkTrackerWidget
//
//  Created by David Harris on 26/02/2026.
//

import WidgetKit
import SwiftUI

@main
struct DrinkTrackerWidgetBundle: WidgetBundle {
    var body: some Widget {
        DrinkTrackerWidget()
        DrinkTrackerWidgetControl()
        DrinkTrackerWidgetLiveActivity()
    }
}
