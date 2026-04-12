//
//  AlarmsRowView.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 9/4/26.
//

import SwiftUI

// Represents a single row within the AlarmList
struct AlarmRowView: View {
    @Bindable var alarm: Alarm
    
    var body: some View {
        Toggle(isOn: $alarm.isActive) {
            VStack(alignment: .leading, spacing: 4) {
                Text(alarm.time, style: .time)
                    .font(.largeTitle)
                Text(alarm.label.isEmpty ? "Alarm" : alarm.label)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 10)
        .onChange(of: alarm.isActive) {_, newValue in
            if newValue == false {
                AlarmViewModel.shared.deactivateAlarm(alarm)
            } else {
                AlarmViewModel.shared.reactivateAlarm(alarm)
            }
        }
    }
}

#Preview {
    let mockAlarm = Alarm(time: Date(), label: "Gym Session", isActive: true)
    
    return AlarmRowView(alarm: mockAlarm)
        .padding()
        .modelContainer(for: Alarm.self, inMemory: true)
}
