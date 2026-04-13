//
//  IntrocourseAppApp.swift
//  IntrocourseApp
//

import SwiftUI
import SwiftData

@main
struct SocialAlarmApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Alarm.self, Friend.self])
    }
}
