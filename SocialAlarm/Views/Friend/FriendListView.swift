//
//  FriendListView.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 11/4/26.
//

import SwiftUI
import SwiftData
import AlertToast

// The list of all friends
struct FriendListView : View {
    @Query private var friends: [Friend]
    @Environment(\.modelContext) private var context
    
    private var viewModel = FriendViewModel.shared
    @State private var isPresentingNewFriend: Bool = false
    @State private var showSuccessToast: Bool = false
    
    var body: some View {
        NavigationStack {
            Group {
                if friends.isEmpty {
                    VStack(spacing: 20) {
                        Text("No friends yet.")
                            .foregroundColor(.secondary)
                        
                        
                        Button(action: {
                            isPresentingNewFriend = true
                        }) {
                            Text("Add Friend")
                                .fontWeight(.semibold)
                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.regular)
                    }
                } else {
                    List {
                        Section {
                            ForEach(friends) { friend in
                                FriendRowView(friend: friend)
                            }
                            .onDelete {indexSet in
                                viewModel.deleteFriend(at: indexSet, from: friends, context: context)
                            }
                        } footer: {
                            Text("Note: You will send actual notifications all of these friends, so better get up!")
                        }
                    }
                }
            }
            .navigationTitle("My Friends")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        isPresentingNewFriend = true
                    }) {
                        Image(systemName: "plus")
                            .fontWeight(.semibold)
                    }
                }
            }
            .sheet(isPresented: $isPresentingNewFriend) {
                FriendSheetView(friends: friends, showToast: $showSuccessToast)
            }
            .toast(isPresenting: $showSuccessToast) {
                AlertToast(
                    displayMode: .hud,
                    type: .complete(.green),
                    title: "Friend Added!"
                )
            }
        }
    }
}
#Preview {
    FriendListView()
}
