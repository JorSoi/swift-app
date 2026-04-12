//
//  Alarm.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 9/4/26.
//

import Foundation
import SwiftData

@Model
final class Alarm: Identifiable {
    var id: UUID
    var time: Date
    var label: String
    var isActive: Bool
    
    init(id: UUID = UUID(), time: Date, label: String, isActive: Bool) {
        self.id = id
        self.time = time
        self.label = label
        self.isActive = isActive
    }
}
