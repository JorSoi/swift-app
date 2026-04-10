//
//  Alarm.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 9/4/26.
//

import Foundation
import AlarmKit
import AppIntents

struct Alarm: Identifiable {
    let id = UUID()
    var time: Date
    var label: String
    var isActive: Bool
}


func scheduleAlarm () async {
}
