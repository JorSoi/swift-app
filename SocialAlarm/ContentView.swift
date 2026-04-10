//
//  ContentView.swift
//  Hello World App
//
//  Created by Jorim Soika on 7/4/26.
//

import SwiftUI
import AlarmKit

struct ContentView: View {
    @State private var isAuthorized: Bool = false
    
    var body: some View {
        Group {
            if isAuthorized {
                TabView {
                    Tab("My Alarms", systemImage: "alarm.fill") {
                        AlarmListView()
                    }
                    
                    Tab("My Friends", systemImage: "person.2.fill") {
                        // TODO: Adding Friends View in different Issue
                    }
                }
            } else {
                VStack(spacing: 12) {
                    Image(systemName: "exclamationmark.circle")
                        .resizable()
                        .frame(width: 30, height: 30)
                        .foregroundStyle(.red)
                        .padding(8)
                        .background(.red .opacity(0.12))
                        .cornerRadius(999)
                    
                    Text("Please allow alarms in the settings to use this app").multilineTextAlignment(.center)
                }.padding(24)
            }
        }.task {
            do {
                try await checkAndAuthorize()
            } catch {
                print(error.localizedDescription)
            }
        }
    }
    
    
    func checkAndAuthorize () async throws {
        switch AlarmManager.shared.authorizationState {
        case .notDetermined:
            let status = try await AlarmManager.shared.requestAuthorization()
            isAuthorized = status == .authorized
        case .denied:
            isAuthorized = false
        case .authorized:
            isAuthorized = true
        @unknown default:
            fatalError("Unknown Authorization State")
        }
    }
}

#Preview {
    ContentView()
}
