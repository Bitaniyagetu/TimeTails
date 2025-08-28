//
//  StudyLogManager.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 6/17/25.
//

import Foundation

class StudyLogManager: ObservableObject {
    @Published var sessions: [StudySession] = []

    func addSession(duration: Int) {
        let newSession = StudySession(date: Date(), duration: duration)
        sessions.append(newSession)
    }
}
