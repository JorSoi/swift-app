//
//  AlarmsView.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 9/4/26.
//


import SwiftUI

// The list of all alarms
struct AlarmListView : View {
    @State private var alarms: [Alarm] = [
        Alarm(time: Date(), label: "Wake Up", isActive: true),
        Alarm(time: Date(), label: "Gym", isActive: false),
        Alarm(time: Date(), label: "Bedtime", isActive: true)
    ]
    
    @State private var isPresentingNewAlarm: Bool = false
    
    var body: some View {
        NavigationStack {
            Group {
                if alarms.isEmpty {
                    VStack(spacing: 20) {
                        Text("No alarms set.")
                            .foregroundColor(.secondary)
                            
                     
                        Button(action: {
                            isPresentingNewAlarm = true
                        }) {
                            Text("Create Alarm")
                                .fontWeight(.semibold)
                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.regular)
                    }
                } else {
                    List {
                        ForEach($alarms) { $alarm in
                            AlarmRowView(alarm: $alarm)
                        }
                    }
                }
            }
            
            .navigationTitle("My Alarms")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        isPresentingNewAlarm = true
                    }) {
                        Image(systemName: "plus")
                            .fontWeight(.semibold)
                    }
                }
            }
            .sheet(isPresented: $isPresentingNewAlarm) {
                AlarmSheetView()
            }
        }
    }
}
#Preview {
    ContentView()
}
