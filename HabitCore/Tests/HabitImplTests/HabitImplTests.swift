import XCTest
import HabitAPI
@testable import HabitImpl

final class HabitImplTests: XCTestCase {
    
    private var repository: InMemoryHabitRepository!
    
    override func setUp(){
        super.setUp()
        repository = InMemoryHabitRepository()
    }
    
    override func tearDown() {
        repository = nil
        super.tearDown()
    }
    
    func testSaveAndGetAll() {
        // GIVEN
        let habit = Habit(title: "Drink water")
        
        // WHEN
        repository.save(habit)
        let allHabits = repository.getAll()
        
        //THEN
        XCTAssertEqual(allHabits.count, 1)
        XCTAssertEqual(allHabits.first?.title, "Drink water")
        
    }
    
    func testMultipleHabit() {
        //GIVEN
        let habit1 = Habit(title: "Morning run")
        let habit2 = Habit(title: "Read a book")
        
        
        // WHEN
        repository.save(habit1)
        repository.save(habit2)
        let allHabits = repository.getAll()
        
        // THEN
        XCTAssertEqual(allHabits.count, 2)
        XCTAssertTrue(allHabits.contains(where: {$0.title == "Morning run"}))
        XCTAssertTrue(allHabits.contains(where: {$0.title == "Read a book"}))
        
        
    }
    
    func testExample() throws {
        // XCTest Documentation
        // https://developer.apple.com/documentation/xctest

        // Defining Test Cases and Test Methods
        // https://developer.apple.com/documentation/xctest/defining_test_cases_and_test_methods
    }
}
