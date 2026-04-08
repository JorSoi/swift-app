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
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            
            Text("Hello, world!")
            
            Button(test) {
                test = "clicked"
            }
        }
    }
}

#Preview {
    ContentView()
}
