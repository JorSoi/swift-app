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
    
    var friends: [Friend] = [Friend(firstName: "Jorim", lastName: "Soika", email: "jorim.soika@gmx.de")]
    
    // MARK: - Add Friend
    func addFriend(firstName: String, lastName: String, email: String) {
        friends.append(Friend(firstName: firstName, lastName: lastName, email: email))
    }
    
    // MARK: - Delete Friend
    func deleteFriend(at offsets: IndexSet) {
        friends.remove(atOffsets: offsets)
    }
    
    // MARK: - Notify Friends
    func notifyFriends() {
        // TODO: Handled in Issue #14
    }
    
}
