//
//  SnoozeIntent.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 10/4/26.
//

import AppIntents
import AlarmKit
import Foundation

struct CustomSnoozeIntent: LiveActivityIntent {
    static var title: LocalizedStringResource = "Snooze Alarm"
    
    // Pass the alarmID for alarm to snooze
    @Parameter
    var alarmID: String
    
    init() {}
    
    init(alarmID: UUID) {
        self.alarmID = alarmID.uuidString
    }
    
    // MARK: - Placeholder Function
    func notifyFriends() {
        print("Placeholder function triggered for alarm: \(alarmID)")
        // TODO: Handled by Issue #14
    }
    
    func perform() async throws -> some IntentResult {
            print("Executing SnoozeIntent for alarm: \(alarmID)")
            
            guard let originalUUID = UUID(uuidString: alarmID) else {
                print("Invalid Alarm ID")
                return .result()
            }
            
            // Send notification to friends
            notifyFriends()
            
            // Call the new snooze method on the ViewModel
            await AlarmViewModel.shared.snoozeAlarm(id: originalUUID, minutesToAdd: 1) // Using 1 min for debugging purposes
            
            return .result()
        }
}
