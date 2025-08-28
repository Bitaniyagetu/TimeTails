//
//  PomodoroView.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 6/17/25.
//
import SwiftUI
import UserNotifications

struct PomodoroView: View {
    var totalHours: Double
    var focusDuration: Int
    var breakDuration: Int

    @State private var isFocusTime = true
    @State private var timeRemaining = 0
    @State private var isRunning = true
    @State private var totalStudySeconds = 0
    @State private var completedHours = 0

    @State private var showHourAlert = false
    @State private var showFinalAlert = false
    @State private var showFinalSummary = false
    @State private var showReminderPrompt = false
    @State private var showAddTimeSheet = false
    @State private var additionalHours = 0.5

    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var logManager: StudyLogManager

    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    // Custom colors
    let darkBlue = Color(red: 15/255, green: 23/255, blue: 42/255)
    let mediumGray = Color(red: 107/255, green: 114/255, blue: 128/255)
    let lightGray = Color(red: 229/255, green: 231/255, blue: 235/255)

    var body: some View {
        ZStack {
            // Gradient background
            LinearGradient(
                gradient: Gradient(colors: [darkBlue, Color.black]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {
                Text(isFocusTime ? "📚 Focus Time" : "☕ Break Time")
                    .font(.title)
                    .bold()
                    .foregroundColor(lightGray)

                Text(formatTime(timeRemaining))
                    .font(.system(size: 48, weight: .medium, design: .monospaced))
                    .foregroundColor(.white)

                Text("Completed: \(timeFormatted(totalStudySeconds)) / Goal: \(String(format: "%.1f", totalHours)) hr")
                    .foregroundColor(mediumGray)

                HStack(spacing: 16) {
                    Button(isRunning ? "Pause" : "Resume") {
                        isRunning.toggle()
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.gray.opacity(0.3))
                    .foregroundColor(.white)
                    .cornerRadius(10)

                    Button("⏭ Finish Cycle") {
                        skipCycleAndCountTime()
                    }
                    .padding()
                    .background(Color.gray.opacity(0.6))
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                .padding(.horizontal)

                Button("End Session") {
                    isRunning = false
                    showFinalSummary = true
                }
                .foregroundColor(.gray)
                .padding(.top, 8)
            }
            .padding()

            if showAddTimeSheet {
                Color.black.opacity(0.4).edgesIgnoringSafeArea(.all)

                VStack(spacing: 20) {
                    Text("⏱ Add More Time")
                        .font(.headline)
                        .foregroundColor(.black)

                    Picker("Hours", selection: $additionalHours) {
                        ForEach(Array(stride(from: 0.5, through: 4.0, by: 0.5)), id: \.self) { value in
                            Text("\(String(format: "%.1f", value)) hr")
                        }
                    }
                    .labelsHidden()
                    .frame(height: 150)
                    .clipped()

                    HStack {
                        Button("Cancel") {
                            showAddTimeSheet = false
                        }
                        .padding()
                        .background(Color.gray.opacity(0.7))
                        .foregroundColor(.white)
                        .cornerRadius(10)

                        Button("Add \(String(format: "%.1f", additionalHours)) hr") {
                            showAddTimeSheet = false
                            isRunning = true
                        }
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(20)
                .shadow(radius: 20)
                .padding(.horizontal, 40)
            }
        }

        .onAppear {
            isFocusTime = true
            timeRemaining = focusDuration
        }

        .onReceive(timer) { _ in
            guard isRunning else { return }

            if timeRemaining > 0 {
                timeRemaining -= 1
                if isFocusTime {
                    totalStudySeconds += 1
                }
            } else {
                completeCurrentCycle()
            }
        }

        // Alerts
        .alert("✅ Hour Completed!", isPresented: $showHourAlert) {
            Button("Continue") {}
        } message: {
            Text("Keep going! You're doing great.")
        }

        .alert("🎉 Study Goal Complete", isPresented: $showFinalAlert) {
            Button("Add More Time") {
                showAddTimeSheet = true
            }
            Button("End Session", role: .destructive) {
                showFinalSummary = true
            }
        } message: {
            Text("You’ve completed your goal of \(String(format: "%.1f", totalHours)) hour(s). Great job!")
        }

        .alert("🎓 Session Complete", isPresented: $showFinalSummary) {
            Button("Done") {
                logManager.addSession(duration: totalStudySeconds)
                showReminderPrompt = true
            }
        } message: {
            Text("You studied for \(timeFormatted(totalStudySeconds)). Excellent work!")
        }

        .alert("🔔 Stay on Track?", isPresented: $showReminderPrompt) {
            Button("Yes, Remind Me") {
                requestNotificationPermissionIfNeeded()
                dismiss()
            }
            Button("Not Now", role: .cancel) {
                dismiss()
            }
        } message: {
            Text("Would you like to receive reminders to stay consistent with your study sessions?")
        }
    }

    // MARK: - Helpers

    func formatTime(_ seconds: Int) -> String {
        let minutes = seconds / 60
        let secs = seconds % 60
        return String(format: "%02d:%02d", minutes, secs)
    }

    func timeFormatted(_ seconds: Int) -> String {
        let hrs = seconds / 3600
        let mins = (seconds % 3600) / 60
        return "\(hrs)h \(mins)m"
    }

    func completeCurrentCycle() {
        checkIfHourCompleted()

        if totalStudySeconds >= Int(totalHours * 3600) {
            isRunning = false
            showFinalAlert = true
        } else {
            isFocusTime.toggle()
            timeRemaining = isFocusTime ? focusDuration : breakDuration
        }
    }

    func skipCycleAndCountTime() {
        if isFocusTime {
            totalStudySeconds += focusDuration
        }
        completeCurrentCycle()
    }

    func checkIfHourCompleted() {
        let hoursSoFar = totalStudySeconds / 3600
        if hoursSoFar > completedHours {
            completedHours = hoursSoFar
            showHourAlert = true
        }
    }

    func requestNotificationPermissionIfNeeded() {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            if settings.authorizationStatus == .notDetermined {
                UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
                    if let error = error {
                        print("Notification permission error: \(error)")
                    }
                }
            }
        }
    }
}
