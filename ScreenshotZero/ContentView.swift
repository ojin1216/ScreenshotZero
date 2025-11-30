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
        VStack {
            Spacer()

            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")

            Spacer()

            BannerAdView(adUnitID: adUnitID)
                .frame(height: 50)
        }
    }
}

#Preview {
    ContentView()
}
