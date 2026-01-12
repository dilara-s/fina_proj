//
//  Component.swift
//  HabitTrackerApp
//
//  Created by дилара  on 09.01.2026.
//

import Foundation

struct Component: Codable {
    let type: String
    let text: String?
    let placeholder: String?
    let title: String?
    let action: String?
    let style: Style?
}
