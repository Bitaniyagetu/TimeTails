//
//  MainAppView.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 6/19/25.
//

import SwiftUI

struct MainAppView: View {
    var totalHours: Double
    var focusDuration: Int
    var breakDuration: Int

    var body: some View {
        TabView {
            PomodoroView(
                totalHours: totalHours,
                focusDuration: focusDuration,
                breakDuration: breakDuration
            )
            .tabItem {
                Label("Study", systemImage: "timer")
            }

            ProgressView()
                .tabItem {
                    Label("Progress", systemImage: "chart.bar")
                }
            ReminderView()
                .tabItem {
                    Label("Reminder", systemImage: "bell")
                }

        }
    }
}
