//
//  Friend.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 11/4/26.
//

import Foundation

struct Friend: Identifiable, Codable {
    let id = UUID()
    var firstName: String
    var lastName: String
    var email: String
    var isNotificationEnabled = true
    
    // Explicitly list only the properties we want to send to Make
    enum CodingKeys: String, CodingKey {
        case firstName
        case lastName
        case email
        case isNotificationEnabled
    }
}
