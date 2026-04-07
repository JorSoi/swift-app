//
//  ContentView.swift
//  IntrocourseApp
//

import SwiftUI

struct ContentView: View {
    var body: some View {
      
            Section {
                HStack {
                    Label("Whistkers", systemImage: "cat.fill")
                    Spacer()
                    Text("Tightrope walking")}
                HStack {
                    Label("Butlers", systemImage: "dog.fill")
                    Spacer()
                    Text("Bark walking")}
                HStack {
                    Label("Whistkers", systemImage: "fish.fill")
                    Spacer()
                    Text("Flap walking")}
                HStack {
                    Label("Birdie", systemImage: "bird.fill")
                    Spacer()
                    Text("Swing walking")}
            
        }.padding(EdgeInsets(top: 20, leading: 10, bottom: 20, trailing: 20)).background(Color.gray.opacity(0.3)).cornerRadius(20)
        
            .padding(EdgeInsets(top: 0,leading: 10, bottom: 1, trailing: 10))
        
        
    }
}

#Preview {
    ContentView()
}
