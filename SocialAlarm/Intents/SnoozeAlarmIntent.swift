//
//  SnoozeIntent.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 10/4/26.
//

import AppIntents
import AlarmKit
import Foundation
import SwiftData

struct SnoozeAlarmIntent: LiveActivityIntent {
    static var title: LocalizedStringResource = "Snooze Alarm"
    
    // Pass the alarmID for alarm to snooze
    @Parameter
    var alarmID: String
    
    init() {}
    
    init(alarmID: UUID) {
        self.alarmID = alarmID.uuidString
    }
    
    func perform() async throws -> some IntentResult {
        print("Executing SnoozeIntent for alarm: \(alarmID)")
        
        guard let originalUUID = UUID(uuidString: alarmID) else {
            print("Invalid Alarm ID")
            return .result()
        }
        
        await Task { @MainActor in
            do {
                // Initialize the container
                let container = try ModelContainer(for: Alarm.self, Friend.self)
                let context = container.mainContext
                
                // Fetch all friends
                let friendDescriptor = FetchDescriptor<Friend>()
                let friends = try context.fetch(friendDescriptor)
                
                // Send notification to friends by passing the fetched array
                await FriendViewModel.shared.notifyFriends(friends: friends)
                
                // Fetch the specific alarm to snooze
                let alarmDescriptor = FetchDescriptor<Alarm>(predicate: #Predicate { $0.id == originalUUID })
                
                if let alarm = try context.fetch(alarmDescriptor).first {
                    // Pass the fetched Alarm model to the async ViewModel function
                    await AlarmViewModel.shared.snoozeAlarm(alarm, minutesToAdd: 1)
                    
                    // Force save the context
                    try context.save()
                    print("Successfully snoozed and updated SwiftData for \(originalUUID)")
                } else {
                    print("CRITICAL: Alarm not found in SwiftData.")
                }
            } catch {
                print("Failed to access SwiftData or fetch data: \(error)")
            }
        }.value
        
        return .result()
    }
}
