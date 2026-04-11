//
//  AlarmViewModel.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 10/4/26.
//

import SwiftUI
import Observation
import AlarmKit

@Observable
class AlarmViewModel {
    static let shared = AlarmViewModel()
    
    var alarms: [Alarm] = []
    
    // MARK: - Deactivate Alarm
    @MainActor
    func deactivateAlarm(id: UUID) {
        if let index = alarms.firstIndex(where: { $0.id == id }) {
            // Update local state
            alarms[index].isActive = false
            
            // Cancel the alarm in AlarmKit
            do {
                try AlarmManager.shared.cancel(id: id)
                print("Successfully canceled system schedule for \(id)")
            } catch let error as NSError where error.domain == "com.apple.AlarmKit.Alarm" && error.code == 0 {
                // The alarm was already gone (Intent stopped it). This is expected.
                print("System schedule already cleared by intent. All good.")
            } catch {
                // Something actually went wrong. The system alarm is STILL ACTIVE.
                print("CRITICAL: Failed to cancel alarm: \(error)")
                
                // Roll back the UI state
                alarms[index].isActive = true
                
                return // Quit execution
            }
            
            print("Alarm successfully deactivated locally and in system.")
        }
    }
    
    // MARK: - Reactivate Alarm
    func reactivateAlarm(id: UUID) {
        guard let index = alarms.firstIndex(where: { $0.id == id }) else {
            return
        }
        
        // Update local state
        alarms[index].isActive = true
        let alarmToReactivate = alarms[index]
        
        // Scheduling is async, so we wrap it in a Task
        Task {
            do {
                try await scheduleInAlarmKit(
                    id: alarmToReactivate.id,
                    time: alarmToReactivate.time,
                    label: alarmToReactivate.label
                )
                print("Successfully reactivated alarm \(id) in AlarmKit")
            } catch {
                print("Failed to reactivate alarm in AlarmKit: \(error)")
                
                // Optionally revert the toggle if scheduling fails
                await MainActor.run {
                    if let revertIndex = self.alarms.firstIndex(where: { $0.id == id }) {
                        self.alarms[revertIndex].isActive = false
                    }
                }
            }
        }
    }
    
    // MARK: - Delete Alarm
    func deleteAlarm(at offsets: IndexSet) {
        for index in offsets {
            let alarmID = alarms[index].id
            try? AlarmManager.shared.cancel(id: alarmID)
        }
        
        alarms.remove(atOffsets: offsets)
        
        print("Successfully removed alarm permanently")
    }
    
    // MARK: - Create Alarm
    func createAlarm(time: Date, label: String) async throws {
        let sharedID = UUID()
        
        // Generate and schedule using the helper method
        try await scheduleInAlarmKit(id: sharedID, time: time, label: label)
        
        // Update local state
        alarms.append(Alarm(id: sharedID, time: time, label: label, isActive: true))
    }
    
    // MARK: - Snooze Logic
    
    @MainActor
    func snoozeAlarm(id: UUID, minutesToAdd: Int = 10) async {
        // Find the existing alarm
        guard let index = alarms.firstIndex(where: { $0.id == id }) else {
            print("Alarm not found for snoozing.")
            return
        }
        
        let existingAlarm = alarms[index]
        
        // Calculate the new time
        guard let newTime = Calendar.current.date(byAdding: .minute, value: minutesToAdd, to: Date()) else {
            print("Failed to calculate snooze time.")
            return
        }
        
        // Cancel the current schedule in AlarmKit (safeguard before rescheduling)
        do {
            try AlarmManager.shared.cancel(id: id)
        } catch {
            print("Failed to cancel original alarm schedule: \(error)")
        }
        
        // Reschedule using the SAME ID and the new time
        do {
            try await scheduleInAlarmKit(id: id, time: newTime, label: existingAlarm.label)
            print("Successfully snoozed and rescheduled alarm \(id) for \(minutesToAdd) minutes.")
        } catch {
            print("Failed to reschedule snoozed alarm in AlarmKit: \(error)")
        }
    }
    
    // MARK: - Submit Alarm to AlarmKit
    /// Reusable logic to configure and schedule an alarm in AlarmKit
    private func scheduleInAlarmKit(id: UUID, time: Date, label: String) async throws {
        let snoozeButton = AlarmButton(text: "Snooze", textColor: .white, systemImageName: "repeat.circle")
        
        let alert = AlarmPresentation.Alert(
            title: LocalizedStringResource(stringLiteral: label),
            secondaryButton: snoozeButton,
            secondaryButtonBehavior: .custom)
        
        let presentation = AlarmPresentation(alert: alert)
        
        let attributes = AlarmKit.AlarmAttributes<SocialAlarmAttributes>(
            presentation: presentation,
            tintColor: .blue
        )
        
        let components = Calendar.current.dateComponents([.hour, .minute], from: time)
        let hour = components.hour ?? 0
        let minute = components.minute ?? 0
        
        let targetTime = AlarmKit.Alarm.Schedule.Relative.Time(hour: hour, minute: minute)
        let schedule = AlarmKit.Alarm.Schedule.relative(
            AlarmKit.Alarm.Schedule.Relative(time: targetTime, repeats: .never)
        )
        
        let config = AlarmManager.AlarmConfiguration(
            schedule: schedule,
            attributes: attributes,
            stopIntent: StopAlarmIntent(alarmID: id),
            secondaryIntent: SnoozeAlarmIntent(alarmID: id)
        )
        
        _ = try await AlarmManager.shared.schedule(id: id, configuration: config)
        print("Alarm scheduled for \(hour):\(String(format: "%02d", minute)) with label '\(label)'")
    }
}
