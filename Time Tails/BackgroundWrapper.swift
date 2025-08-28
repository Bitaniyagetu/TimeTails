//
//  BackgroundWrapper.swift
//  Time Tails
//
//  Created by Bitaniya Getu on 8/26/25.
//

import Foundation


import SwiftUI

struct BackgroundWrapper<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 35/255, green: 35/255, blue: 70/255),
                    Color(red: 55/255, green: 55/255, blue: 90/255)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            content
        }
    }
}
