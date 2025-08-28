//
//  SettingsView.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 6/19/25.
//
import SwiftUI

struct SettingsView: View {
    @Binding var totalHours: Double
    @Binding var focus: Double
    @Binding var rest: Double

    var body: some View {
        ZStack {
            // BACKGROUND GRADIENT
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 35/255, green: 35/255, blue: 60/255),
                    Color(red: 60/255, green: 60/255, blue: 90/255)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            // MAIN CONTENT
            NavigationView {
                List {
                    Section(header: Text("Today's Goal").foregroundColor(.white)) {
                        Stepper(value: $totalHours, in: 0.5...8, step: 0.5) {
                            Text("Study: \(String(format: "%.1f", totalHours)) hrs")
                                .foregroundColor(.white)
                        }
                    }

                    Section(header: Text("Pomodoro Durations").foregroundColor(.white)) {
                        Stepper(value: $focus, in: 20...50, step: 5) {
                            Text("Focus: \(Int(focus)) min")
                                .foregroundColor(.white)
                        }
                        Stepper(value: $rest, in: 3...15, step: 1) {
                            Text("Break: \(Int(rest)) min")
                                .foregroundColor(.white)
                        }
                    }
                }
                .listStyle(InsetGroupedListStyle())
                .background(Color.clear)
                .scrollContentBackground(.hidden)
                .navigationTitle("Settings")
                .navigationBarTitleDisplayMode(.large)
            }
        }
    }
}
