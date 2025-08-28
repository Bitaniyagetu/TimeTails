//
//  ReminderView.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 6/20/25.
//

import SwiftUI

struct ReminderView: View {
    @State private var selectedTime = Date()
    
    var body: some View {
        VStack(spacing: 24) {
            Text("🔔 Daily Reminder")
                .font(.title2)
                .bold()

            DatePicker("Select time", selection: $selectedTime, displayedComponents: .hourAndMinute)
                .datePickerStyle(WheelDatePickerStyle())
                .labelsHidden()
                .frame(height: 150)

            Button("Set Reminder") {
                let calendar = Calendar.current
                let hour = calendar.component(.hour, from: selectedTime)
                let minute = calendar.component(.minute, from: selectedTime)
                ReminderManager.shared.scheduleReminder(at: hour, minute: minute)
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)

            Spacer()
        }
        .padding()
    }
}
