// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation
import HabitAPI

public final class InMemoryHabitRepository: HabitRepository{
    
    private var habits: [Habit] = []
    
    public init() {}
    public func save(_ habit: HabitAPI.Habit) {
        habits.append(habit)
    }
    
    public func getAll() -> [HabitAPI.Habit] {
        return habits
    }
    
}
