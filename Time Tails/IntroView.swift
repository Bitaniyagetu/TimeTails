//
//  IntroView.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 6/19/25.
//


import SwiftUI

struct IntroView: View {
    @Binding var showIntro: Bool

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            LottieView(animationName: "pomodoro_intro")
                .frame(height: 250)

            Text("🌀Welcome to Time Tails!🌀")
                .font(.largeTitle)
                .bold()
                .multilineTextAlignment(.center)

            Text("""
                This app uses the Pomodoro technique:
                Work in 25-minute focus sessions followed by 5-minute breaks.
                """)
                .multilineTextAlignment(.center)
                .padding()

            Spacer()

            Button("Let's Go!") {
                withAnimation {
                    showIntro = false
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .transition(.opacity)
    }
}



