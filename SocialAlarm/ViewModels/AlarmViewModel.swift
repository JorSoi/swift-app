//
//  AlarmViewModel.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 10/4/26.
//

import SwiftUI
import Observation
import AlarmKit
import SwiftData
import os

@Observable
class AlarmViewModel {
    static let shared = AlarmViewModel()
    
    // MARK: - Deactivate Alarm
    @MainActor
    func deactivateAlarm(_ alarm: Alarm) {
        // Optimistically update State
        alarm.isActive = false
        
        do {
            try AlarmManager.shared.cancel(id: alarm.id)
            Logger.shared.info("Successfully canceled system schedule for \(alarm.id)")
        } catch let error as NSError where error.domain == "com.apple.AlarmKit.Alarm" && error.code == 0 {
            Logger.shared.info("System schedule already cleared by intent. All good.")
        } catch {
            Logger.shared.critical("CRITICAL: Failed to cancel alarm: \(error)")
            
            // Reset Alarm on error
            alarm.isActive = true
        }
    }
    
    // MARK: - Reactivate Alarm
    @MainActor
    func reactivateAlarm(_ alarm: Alarm) {
        Task {
            do {
                try await scheduleInAlarmKit(
                    id: alarm.id,
                    time: alarm.time,
                    label: alarm.label
                )
                alarm.isActive = true
                Logger.shared.info("Successfully reactivated alarm \(alarm.id) in AlarmKit")
            } catch {
                Logger.shared.error("Failed to reactivate alarm in AlarmKit: \(error)")
                
                // Update Alarm
                alarm.isActive = false
            }
        }
    }
    
    // MARK: - Delete Alarm
    func deleteAlarm(at offsets: IndexSet, from alarms: [Alarm], context: ModelContext) {
        for index in offsets {
            let alarm = alarms[index]
            try? AlarmManager.shared.cancel(id: alarm.id) // Cancel in system
            context.delete(alarm) // Delete from SwiftData
        }
    }
    
    // MARK: - Create Alarm
    @MainActor
    func createAlarm(time: Date, label: String, context: ModelContext) async throws {
        let sharedID = UUID()
        
        // Generate and schedule using the helper method
        try await scheduleInAlarmKit(id: sharedID, time: time, label: label)
        
        // Create and insert into SwiftData
        let newAlarm = Alarm(id: sharedID, time: time, label: label, isActive: true)
        context.insert(newAlarm)
    }
    
    // MARK: - Snooze Logic
    @MainActor
    func snoozeAlarm(_ alarm: Alarm, minutesToAdd: Int = 10) async {
        guard let newTime = Calendar.current.date(byAdding: .minute, value: minutesToAdd, to: Date()) else {
            return
        }
        
        do {
            try AlarmManager.shared.cancel(id: alarm.id)
        } catch {
            Logger.shared.error("Failed to cancel original alarm schedule: \(error)")
        }
        
        do {
            try await scheduleInAlarmKit(id: alarm.id, time: newTime, label: alarm.label)
            Logger.shared.info("Successfully snoozed and rescheduled alarm.")
        } catch {
            Logger.shared.info("Failed to reschedule snoozed alarm: \(error)")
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
        Logger.shared.info("Alarm scheduled for \(hour):\(String(format: "%02d", minute)) with label '\(label)'")
    }
}
