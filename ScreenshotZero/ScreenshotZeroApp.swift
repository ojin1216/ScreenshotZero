//
//  ScreenshotZeroApp.swift
//  ScreenshotZero
//
//  Created by OJIN on 11/23/25.
//

import SwiftUI
import GoogleMobileAds

@main
struct ScreenshotZeroApp: App {

    init() {
        MobileAds.shared.start(completionHandler: nil)
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
