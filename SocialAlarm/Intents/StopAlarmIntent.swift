//
//  StopAlarmIntent.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 11/4/26.
//

import AppIntents
import AlarmKit
import Foundation
import SwiftData
import os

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
        guard let originalUUID = UUID(uuidString: alarmID) else {
            Logger.shared.error("Invalid Alarm ID")
            return .result()
        }
        
        // Execute on the MainActor to safely interact with ViewModel and SwiftData's mainContext
        await MainActor.run {
            do {
                // 1. Initialize the SwiftData container
                let container = try ModelContainer(for: Alarm.self)
                let context = container.mainContext
                
                // 2. Fetch the specific alarm matching the UUID
                let descriptor = FetchDescriptor<Alarm>(predicate: #Predicate { $0.id == originalUUID })
                
                if let alarm = try context.fetch(descriptor).first {
                    // 3. Pass the fetched Alarm model to your ViewModel
                    AlarmViewModel.shared.deactivateAlarm(alarm)
                    
                    // Save updated UI
                    try context.save()
                    Logger.shared.info("Successfully deactivated and updated SwiftData for \(originalUUID)")
                } else {
                    Logger.shared.critical("CRITICAL: Alarm not found in SwiftData.")
                }
            } catch {
                Logger.shared.error("Failed to access SwiftData or fetch alarm: \(error)")
            }
        }
        
        return .result()
    }
}
