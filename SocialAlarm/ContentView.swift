//
//  ContentView.swift
//  Hello World App
//
//  Created by Jorim Soika on 7/4/26.
//

import SwiftUI

struct ContentView: View {
    @State private var test: String = "hello"
    
    var body: some View {
        TabView {
            Tab("My Alarms", systemImage: "alarm.fill") {
                AlarmListView()
            }
            
           Tab("My Friends", systemImage: "person.2.fill") {
               // TODO: Adding Friends View in different Issue
           }
        }
    }
}

#Preview {
    ContentView()
}
