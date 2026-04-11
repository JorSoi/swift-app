//
//  AlarmsRowView.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 9/4/26.
//

import SwiftUI

// Represents a single row within the AlarmList
struct AlarmRowView: View {
    @Binding var alarm: Alarm
    
    var body: some View {
        Toggle(isOn: $alarm.isActive) {
            VStack(alignment: .leading, spacing: 4) {
                Text(alarm.time, style: .time)
                    .font(.largeTitle)
                Text(alarm.label)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 10)
        .onChange(of: alarm.isActive) {_, newValue in
            if newValue == false {
                AlarmViewModel.shared.deactivateAlarm(id: alarm.id)
            } else {
                AlarmViewModel.shared.reactivateAlarm(id: alarm.id)
            }
        }.onChange(of: alarm.isActive) {_, newValue in
            if newValue == false {
                AlarmViewModel.shared.deactivateAlarm(id: alarm.id)
            } else {
                AlarmViewModel.shared.reactivateAlarm(id: alarm.id)
            }
        }
    }
}

#Preview {
    ContentView()
}
