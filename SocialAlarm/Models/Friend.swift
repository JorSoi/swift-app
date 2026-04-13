//
//  Friend.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 11/4/26.
//

import Foundation
import SwiftData

@Model
final class Friend: Identifiable, Codable {
    var id: UUID
    var firstName: String
    var lastName: String
    var email: String
    var isNotificationEnabled: Bool
    
    // Explicitly list only the properties we want to send to Make
    enum CodingKeys: String, CodingKey {
        case firstName
        case lastName
        case email
        case isNotificationEnabled
    }
    
    init(id: UUID = UUID(), firstName: String, lastName: String, email: String, isNotificationEnabled: Bool = true) {
        self.id = id
        self.firstName = firstName
        self.lastName = lastName
        self.email = email
        self.isNotificationEnabled = isNotificationEnabled
    }
    
    // MARK: - Codable Conformance
    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = UUID() // Generate a new ID since it's not in the CodingKeys
        self.firstName = try container.decode(String.self, forKey: .firstName)
        self.lastName = try container.decode(String.self, forKey: .lastName)
        self.email = try container.decode(String.self, forKey: .email)
        self.isNotificationEnabled = try container.decode(Bool.self, forKey: .isNotificationEnabled)
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(firstName, forKey: .firstName)
        try container.encode(lastName, forKey: .lastName)
        try container.encode(email, forKey: .email)
        try container.encode(isNotificationEnabled, forKey: .isNotificationEnabled)
    }
}
