//
//  AlarmSheetView.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 9/4/26.
//

import SwiftUI
import AlarmKit
import os

// The configuration form allowing the user to setup an alarm
struct AlarmSheetView : View {
    @Environment(\.dismiss) var dismiss
    @State private var viewModel = AlarmViewModel.shared
    @Environment(\.modelContext) private var context
    
    @Binding var showToast: Bool
    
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
                                try await viewModel.createAlarm(time: selectedTime, label: alarmLabel, context: context)
                                showToast = true
                                dismiss()
                            } catch {
                                Logger.shared.error("Failed to schedule alarm: \(error)")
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
}

#Preview {
    AlarmSheetView(showToast: .constant(false))
}
