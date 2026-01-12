// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

public protocol HabitRepository{
    func save(_ habit: Habit)
    func getAll() -> [Habit]
}
