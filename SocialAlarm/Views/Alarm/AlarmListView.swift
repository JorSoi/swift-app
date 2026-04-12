//
//  AlarmsView.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 9/4/26.
//


import SwiftUI
import SwiftData
import AlertToast

// The list of all alarms
struct AlarmListView : View {
    @Query(sort: \Alarm.time) private var alarms: [Alarm]
    @Environment(\.modelContext) private var context
    
    private var viewModel = AlarmViewModel.shared
    @State private var isPresentingNewAlarm: Bool = false
    @State private var showSuccessToast: Bool = false
    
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
                        ForEach(alarms) { alarm in
                            AlarmRowView(alarm: alarm)
                        }
                        .onDelete { indexSet in
                            viewModel.deleteAlarm(at: indexSet, from: alarms, context: context)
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
                AlarmSheetView(showToast: $showSuccessToast)
            }
            .toast(isPresenting: $showSuccessToast) {
                AlertToast(
                    displayMode: .hud,
                    type: .complete(.green),
                    title: "Alarm Added!"
                )
            }
        }
    }
}
#Preview {
    AlarmListView()
}
