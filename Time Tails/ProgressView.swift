//
//  ProgressView.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 6/17/25.
//

import SwiftUI

struct ProgressView: View {
    @EnvironmentObject var logManager: StudyLogManager

    var body: some View {
        NavigationView {
            if logManager.sessions.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "chart.bar.doc.horizontal")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 100)
                        .foregroundColor(.gray)

                    Text("No sessions yet")
                        .font(.title3)
                        .foregroundColor(.gray)

                    Text("Your progress will appear here after your first study session.")
                        .multilineTextAlignment(.center)
                        .foregroundColor(.secondary)
                        .padding(.horizontal)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List {
                    ForEach(logManager.sessions.sorted(by: { $0.date > $1.date })) { session in
                        VStack(alignment: .leading) {
                            Text(formattedDate(session.date))
                                .font(.headline)
                            Text("Studied: \(timeFormatted(session.duration))")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .navigationTitle("📈 Progress")
            }
        }
    }

    func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }

    func timeFormatted(_ seconds: Int) -> String {
        let hrs = seconds / 3600
        let mins = (seconds % 3600) / 60
        return "\(hrs)h \(mins)m"
    }
}
