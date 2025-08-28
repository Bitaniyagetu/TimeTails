//
//  StudySession.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 6/17/25.
//

import Foundation

struct StudySession: Identifiable, Codable {
    let id = UUID()
    let date: Date
    let duration: Int  // in seconds
}
