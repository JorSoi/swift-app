//
//  AlarmSheetView.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 9/4/26.
//

import SwiftUI

// The configuration form allowing the user to setup an alarm
struct AlarmSheetView : View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            // Placeholder content
            Text("Alarm creation form")
                .foregroundColor(.secondary)
            // TODO: Add actual Form here. This is done in another ticket
            
            // Sheet Configuration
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
                            print("Save alarm")
                            dismiss()
                        }) {
                            Image(systemName: "checkmark")
                                .fontWeight(.semibold)
                        }.buttonStyle(.borderedProminent)
                    }
                }
        }
    }}

#Preview {
    ContentView()
}
