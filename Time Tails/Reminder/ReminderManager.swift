//
//  ReminderManager.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 6/20/25.
//

import Foundation
import UserNotifications

class ReminderManager: ObservableObject {
    static let shared = ReminderManager()
    
    func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { granted, _ in
            if granted {
                print("✅ Notifications allowed.")
            } else {
                print("❌ Notifications denied.")
            }
        }
    }

    func scheduleReminder(at hour: Int, minute: Int) {
        let content = UNMutableNotificationContent()
        content.title = "⏰ Time to Focus!"
        content.body = "Let’s get some studying done with Time Tails! 🐾"
        content.sound = .default

        var dateComponents = DateComponents()
        dateComponents.hour = hour
        dateComponents.minute = minute

        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(identifier: "dailyReminder", content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error scheduling reminder: \(error)")
            } else {
                print("Reminder scheduled for \(hour):\(minute)")
            }
        }
    }
}
