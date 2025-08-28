//
//  SettingsContainerView.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 6/19/25.
//

import SwiftUI

struct SettingsContainerView: View {
    @AppStorage("totalHours") private var hours: Double = 1.0
    @AppStorage("focusMinutes") private var focusMin: Double = 25
    @AppStorage("breakMinutes") private var breakMin: Double = 5

    @EnvironmentObject var logManager: StudyLogManager

    var body: some View {
        TabView {
            // Tab 1: Study Timer Setup
            SettingsView(totalHours: $hours, focus: $focusMin, rest: $breakMin)
                .tabItem {
                    Label("Session", systemImage: "calendar")
                }

            // Tab 2: Pomodoro Study Timer
            PomodoroView(
                totalHours: hours,
                focusDuration: Int(focusMin) * 60,
                breakDuration: Int(breakMin) * 60
            )
            .environmentObject(logManager)
            .tabItem {
                Label("Study", systemImage: "book.fill")
            }

            // Tab 3: Progress Tracker
            ProgressView()
                .environmentObject(logManager)
                .tabItem {
                    Label("Progress", systemImage: "chart.bar.fill")
                }
        }
    }
}
