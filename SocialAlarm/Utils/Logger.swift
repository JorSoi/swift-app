//
//  Logger.swift
//  SocialAlarm
//
//  Created by Jorim Soika on 12/4/26.
//

import os
import Foundation

extension Logger {
    // This allows you to filter by "SocialAlarm" in the macOS Console app
    private static var subsystem = Bundle.main.bundleIdentifier ?? "SocialAlarm"
    
    static let shared = Logger(subsystem: subsystem, category: "General")
}
