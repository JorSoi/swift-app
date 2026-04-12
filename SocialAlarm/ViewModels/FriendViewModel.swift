//
//  FriendViewModel.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 11/4/26.
//

import SwiftUI
import Observation
import AlarmKit
import SwiftData
import os

@Observable
class FriendViewModel {
    static let shared = FriendViewModel()
    
    // MARK: - Add Friend
    func addFriend(_ friend: Friend, context: ModelContext) {
        context.insert(friend)
    }
    
    // MARK: - Delete Friend
    func deleteFriend(at offsets: IndexSet, from friends: [Friend], context: ModelContext) {
        for index in offsets {
            let friend = friends[index]
            context.delete(friend)
        }
    }
    
    // MARK: - Notify Friends
    func notifyFriends(friends: [Friend]) async {
        guard let url = URL(string: "https://hook.eu1.make.com/e1qsa7d1865isvgytxd9hrwa76xs2co1") else {
            Logger.shared.error("Invalid Webhook URL")
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        do {
            // Encode the entire friends array into JSON
            let jsonData = try JSONEncoder().encode(friends)
            request.httpBody = jsonData
            
            // Send the request
            let (_, response) = try await URLSession.shared.data(for: request)
            
            // Check for a successful HTTP status code
            if let httpResponse = response as? HTTPURLResponse,
               (200...299).contains(httpResponse.statusCode) {
                Logger.shared.info("Successfully sent friends payload to Make!")
            } else {
                Logger.shared.error("Webhook request failed. Server responded with an error.")
            }
        } catch {
            Logger.shared.error("Error sending webhook request: \(error.localizedDescription)")
        }
    }
}
