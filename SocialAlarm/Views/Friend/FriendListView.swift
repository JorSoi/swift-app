//
//  FriendListView.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 11/4/26.
//

import SwiftUI

// The list of all friends
struct FriendListView : View {
    @Bindable private var viewModel = FriendViewModel.shared
    @State private var isPresentingNewFriend: Bool = false
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.friends.isEmpty {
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
                        ForEach($viewModel.friends) { $friend in
                            FriendRowView(friend: $friend)
                        }.onDelete(perform: viewModel.deleteFriend)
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
                FriendSheetView()
            }
        }
    }
}
#Preview {
    ContentView()
}
