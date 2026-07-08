//
//  SonderApp.swift
//  Sonder
//
//  Created by Petar Sakotic on 7/8/26.
//

import SwiftUI

@main
struct SonderApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}

struct RootView: View {
    @AppStorage("didFinishOnboarding") private var didFinishOnboarding = false

    var body: some View {
        if didFinishOnboarding {
            ContentView()
        } else {
            OnboardingView(onFinish: { didFinishOnboarding = true })
        }
    }
}
