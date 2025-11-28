//
//  Focal_watchOSApp.swift
//  Focal watchOS Watch App
//
//  Created by Niek van de Pas on 25/06/2025.
//

import SwiftUI

@main
struct Focal_watchOS_Watch_AppApp: App {
    var body: some Scene {
        WindowGroup {
            ZStack {
                TimerView()
//                    .environmentObject(settingsManager)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            }
            .background(Color("AppRed"))
        }
    }
}
