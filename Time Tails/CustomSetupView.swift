//
//  CustomSetupView.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 6/19/25.
//
import SwiftUI

struct CustomSetupView: View {
    @State private var totalHours = 1.0
    @State private var focusMinutes = 25.0
    @State private var breakMinutes = 5.0
    @State private var goToMainApp = false

    var body: some View {
        VStack(spacing: 24) {
            Text("🛠 Customize Your Session")
                .font(.title2)
                .bold()

            VStack {
                Text("Study Duration: \(String(format: "%.1f", totalHours)) hr")
                Slider(value: $totalHours, in: 0.5...4.0, step: 0.5)
            }

            VStack {
                Text("Focus Time: \(Int(focusMinutes)) min")
                Slider(value: $focusMinutes, in: 20...50, step: 5)
            }

            VStack {
                Text("Break Time: \(Int(breakMinutes)) min")
                Slider(value: $breakMinutes, in: 3...10, step: 1)
            }

            Button("Start Session") {
                goToMainApp = true
            }
            .buttonStyle(.borderedProminent)
            .padding(.top)

            Spacer()
        }
        .padding()
        .navigationDestination(isPresented: $goToMainApp) {
            MainAppView(
                totalHours: totalHours,
                focusDuration: Int(focusMinutes * 60),
                breakDuration: Int(breakMinutes * 60)
            )
        }
    }
}
