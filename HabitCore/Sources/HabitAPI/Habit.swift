// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

public struct Habit: Identifiable, Codable {
    
    public let id: UUID
    public let title: String
    
    public init(id: UUID = UUID(), title: String) {
        self.id = id
        self.title = title
    }
}

