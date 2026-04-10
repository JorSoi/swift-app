//
//  AlarmSheetView.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 9/4/26.
//

import SwiftUI
import AlarmKit

// The configuration form allowing the user to setup an alarm
struct AlarmSheetView : View {
    @Environment(\.dismiss) var dismiss
    
    @State private var selectedTime = Date()
    @State private var alarmLabel = ""
    
    var body: some View {
        NavigationStack {
            Form {
                // Section for the Time Picker
                Section {
                    DatePicker("Time", selection: $selectedTime, displayedComponents: .hourAndMinute)
                        .datePickerStyle(.wheel)
                        .labelsHidden()
                        .frame(maxWidth: .infinity, alignment: .center)
                }
                
                // Section for the Label Input
                Section {
                    TextField("Label", text: $alarmLabel)
                }
            }
            
            .navigationTitle("New Alarm")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                // Left side Cancel Button
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.black)
                    }
                }
                
                // Right side Save Button
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        Task {
                            do {
                                try await setAlarm()
                                dismiss()
                            } catch {
                                print("Failed to schedule alarm: \(error)")
                            }
                        }
                    }) {
                        Image(systemName: "checkmark")
                            .fontWeight(.semibold)
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
        }
    }
    
    private func setAlarm() async throws {
        let alert = AlarmPresentation.Alert(title: LocalizedStringResource(stringLiteral: alarmLabel))
        let presentation = AlarmPresentation(alert: alert)
        
        // Attributes
        let attributes = AlarmKit.AlarmAttributes<AlarmAttributes>(
            presentation: presentation,
            tintColor: .blue
        )
        
        // 1. Extract the exact hour and minute from the selected Date using the user's current calendar
        let components = Calendar.current.dateComponents([.hour, .minute], from: selectedTime)
        
        // Safely unwrap the time parts
        let hour = components.hour ?? 0
        let minute = components.minute ?? 0
        
        // Construct Schedule
        let targetTime = AlarmKit.Alarm.Schedule.Relative.Time(hour: hour, minute: minute)
        let schedule = AlarmKit.Alarm.Schedule.relative(
            AlarmKit.Alarm.Schedule.Relative(time: targetTime, repeats: .never)
        )
        
        
        let config = AlarmManager.AlarmConfiguration(schedule: schedule, attributes: attributes)
        
        let id = UUID()
        
        _ = try await AlarmManager.shared.schedule(id:id, configuration: config)
        
        // TODO: Create the final Alarm object and save it to your AlarmManager/Database
        
        
        print("Alarm created for \(hour):\(String(format: "%02d", minute)) with label '\(alert.title)'")
    }
}

#Preview {
    ContentView()
}
