//
//  ContentView.swift
//  ScreenshotZero
//
//  Created by OJIN on 11/23/25.
//

import SwiftUI

struct ContentView: View {
    private let adUnitID = "ca-app-pub-7186605966623594/4421568101"

    var body: some View {
        VStack(spacing: 0) {
            NavigationStack {
                CategoryListView(categories: Category.sampleCategories)
            }

            BannerAdView(adUnitID: adUnitID)
                .frame(height: 50)
        }
    }
}

#Preview {
    ContentView()
}
