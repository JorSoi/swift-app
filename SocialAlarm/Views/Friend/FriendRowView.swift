//
//  FriendRowView.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 11/4/26.
//

import SwiftUI

// Represents a single row within the FriendList
struct FriendRowView: View {
    @Bindable var friend: Friend
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: "person.fill").foregroundStyle(.blue).padding(10).background(.blue.opacity(0.2)).cornerRadius(999)
            VStack(alignment: .leading, spacing: 4) {
                Text(friend.firstName + " " + friend.lastName)
                
                Text(friend.email)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Toggle(isOn: $friend.isNotificationEnabled) {
            }.onChange(of: friend.isNotificationEnabled) {_, newValue in
                friend.isNotificationEnabled = newValue
            }
        }
    }
}

#Preview {
    let mockFriend = Friend(firstName: "Jorim", lastName: "Soika", email: "jorim.soika@tum.de")
    
    return FriendRowView(friend: mockFriend)
        .padding()
        .modelContainer(for: Alarm.self, inMemory: true)
}
