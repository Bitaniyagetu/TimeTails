//
//  Time_TailsApp.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 6/17/25.
//

import SwiftUI

@main
struct TimeTailsApp: App {
    @StateObject private var logManager = StudyLogManager()
    @State private var showIntro = true

    var body: some Scene {
        WindowGroup {
            ZStack {
                if showIntro {
                    IntroView(showIntro: $showIntro)
                        .transition(.opacity)
                } else {
                    MainTabView() // <-- ✅ Use the tabbed view here
                        .environmentObject(logManager)
                        .transition(.opacity)
                }
            }
            .onAppear {
                ReminderManager.shared.requestPermission()
            }
            .animation(.easeInOut(duration: 0.5), value: showIntro)
        }
    }
}
