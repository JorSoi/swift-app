//
//  FriendViewModel.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 11/4/26.
//

import SwiftUI
import Observation
import AlarmKit

@Observable
class FriendViewModel {
    static let shared = FriendViewModel()
    
    var friends: [Friend] = [
        Friend(firstName: "Jorim", lastName: "Soika", email: "jorim.soika@gmx.de", isNotificationEnabled: false),
        Friend(firstName: "Nils", lastName: "Backes", email: "jorim.soika@tum.de", isNotificationEnabled: false)
    ]
    
    // MARK: - Add Friend
    func addFriend(firstName: String, lastName: String, email: String) {
        friends.append(Friend(firstName: firstName, lastName: lastName, email: email))
    }
    
    // MARK: - Delete Friend
    func deleteFriend(at offsets: IndexSet) {
        friends.remove(atOffsets: offsets)
    }
    
    // MARK: - Notify Friends
    func notifyFriends() async {
        guard let url = URL(string: "https://hook.eu1.make.com/e1qsa7d1865isvgytxd9hrwa76xs2co1") else {
            print("Invalid Webhook URL")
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
                print("Successfully sent friends payload to Make!")
            } else {
                print("Webhook request failed. Server responded with an error.")
            }
        } catch {
            print("Error sending webhook request: \(error.localizedDescription)")
        }
    }
}
