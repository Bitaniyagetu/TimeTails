//
//  MainTabView.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 6/17/25.
//

//
//  MainTabView.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 6/17/25.
//

import SwiftUI

struct MainTabView: View {
    @AppStorage("totalHours") private var hours: Double = 1.0
    @AppStorage("focusMinutes") private var focusMin: Double = 25
    @AppStorage("breakMinutes") private var breakMin: Double = 5

    @EnvironmentObject var logManager: StudyLogManager

    var body: some View {
        TabView {
            BackgroundWrapper {
                PomodoroView(
                    totalHours: hours,
                    focusDuration: Int(focusMin) * 60,
                    breakDuration: Int(breakMin) * 60
                )
                .environmentObject(logManager)
            }
            .tabItem {
                Label("Study", systemImage: "hourglass")
            }

            BackgroundWrapper {
                ProgressView()
                    .environmentObject(logManager)
            }
            .tabItem {
                Label("Progress", systemImage: "chart.bar.xaxis")
            }

            BackgroundWrapper {
                SettingsView(totalHours: $hours, focus: $focusMin, rest: $breakMin)
            }
            .tabItem {
                Label("Setup", systemImage: "gearshape")
            }
        }
        .accentColor(.blue)
    }
}
