//
//  ContentView.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 6/17/25.
//

import SwiftUI

struct ContentView: View {
    @State private var totalStudyHours: Double = 2.0
    @State private var useCustomTiming = false
    @State private var customFocusMinutes: Double = 25
    @State private var customBreakMinutes: Double = 5

    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Text("🎯 Set Your Study Duration")
                    .font(.title2)
                    .bold()

                Text("\(String(format: "%.1f", totalStudyHours)) Hours")
                    .font(.largeTitle)
                    .monospacedDigit()

                Slider(value: $totalStudyHours, in: 0.5...8.0, step: 0.5)
                    .padding()

                Toggle("Use Custom Timing?", isOn: $useCustomTiming)
                    .padding(.horizontal)

                if useCustomTiming {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("🧠 Focus Duration: \(Int(customFocusMinutes)) min")
                        Slider(value: $customFocusMinutes, in: 20...50, step: 5)

                        Text("☕ Break Duration: \(Int(customBreakMinutes)) min")
                        Slider(value: $customBreakMinutes, in: 3...10, step: 1)
                    }
                    .padding(.horizontal)
                }

                NavigationLink(destination:
                    PomodoroView(
                        totalHours: totalStudyHours,
                        focusDuration: Int(customFocusMinutes) * 60,
                        breakDuration: Int(customBreakMinutes) * 60
                    )
                ) {
                    Text("Start Focus Session")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .cornerRadius(12)
                }
                .padding(.horizontal)
            }
            .padding()
        }
    }
}
