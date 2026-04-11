//
//  StopAlarmIntent.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 11/4/26.
//

import AppIntents
import AlarmKit
import Foundation

struct StopAlarmIntent: LiveActivityIntent {
    static var title: LocalizedStringResource = "Stop Alarm"
    
    // Pass the alarmID for alarm to stop
    @Parameter
    var alarmID: String
    
    init() {}
    
    init(alarmID: UUID) {
        self.alarmID = alarmID.uuidString
    }
    
    func perform() async throws -> some IntentResult {
            print("Executing stop intent for alarm: \(alarmID)")
            
            guard let originalUUID = UUID(uuidString: alarmID) else {
                print("Invalid Alarm ID")
                return .result()
            }
            
            // Deactivate the alarm
            await AlarmViewModel.shared.deactivateAlarm(id: originalUUID)
            
            return .result()
        }
}
