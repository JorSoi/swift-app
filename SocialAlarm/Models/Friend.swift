//
//  Friend.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 11/4/26.
//

import Foundation

struct Friend: Identifiable {
    let id = UUID()
    var firstName: String
    var lastName: String
    var email: String
    var isNotificationEnabled = true
}
