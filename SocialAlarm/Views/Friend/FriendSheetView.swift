//
//  FriendSheetView.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 11/4/26.
//

import SwiftUI
import AlarmKit

// The configuration form allowing the user to add a new friend
struct FriendSheetView : View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) private var context
    @State private var viewModel = FriendViewModel.shared

    let friends: [Friend]
    @Binding var showToast: Bool
    
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var email = ""
    
    var hasUniqueEmail: Bool {
        !friends.contains(where: { $0.email == email })
    }
    
    var isFormValid: Bool {
        let emailRegex = /^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,64}$/
        
        let hasFirstName = !firstName.trimmingCharacters(in: .whitespaces).isEmpty
        let hasLastName = !lastName.trimmingCharacters(in: .whitespaces).isEmpty
        let hasValidEmail = email.contains(emailRegex)
        
        return hasFirstName && hasLastName && hasValidEmail && hasUniqueEmail
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("First Name", text: $firstName)
                    TextField("Last Name", text: $lastName)
                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .textContentType(.emailAddress)
                } header: {
                    Text("Profile Information")
                } footer: {
                   if !hasUniqueEmail {
                       Text("This email already exists. Please choose another one.").foregroundStyle(.red)
                    }
                }
            }
            
            .navigationTitle("New Friend")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                // Left side Cancel Button
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.black)
                    }
                }
                
                // Right side Save Button
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        viewModel.addFriend(Friend(firstName: firstName, lastName: lastName, email: email), context: context)
                        showToast = true
                        dismiss()
                    }) {
                        Image(systemName: "checkmark")
                            .fontWeight(.semibold)
                    }
                    .disabled(!isFormValid)
                    .buttonStyle(.borderedProminent)
                }
            }
        }
    }
}

#Preview {
    FriendSheetView(
        friends: [
            Friend(firstName: "Jorim", lastName: "Soika", email: "jorim.soika@tum.de")
        ],
        showToast: .constant(false)
    )
    .modelContainer(for: Friend.self, inMemory: true)
}
