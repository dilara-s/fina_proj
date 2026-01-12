//
//  HabitTrackerAppUITests.swift
//  HabitTrackerAppUITests
//
//  Created by дилара  on 07.01.2026.
//

import XCTest

final class HabitTrackerAppUITests: XCTestCase {
    
    var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    override func tearDownWithError() throws {
        app = nil
    }

    func testAddHabitFlow() throws {
        // GIVEN
        let addButton = app.navigationBars["My Habits"].buttons["Add"]
        XCTAssertTrue(addButton.exists)
        
        // WHEN
        addButton.tap()
        
        // THEN
        let cancelButton = app.navigationBars.buttons["Cancel"]
        XCTAssertTrue(cancelButton.exists)
        
        // WHEN
        let textField = app.textFields["Title"]
        XCTAssertTrue(textField.exists)
        textField.tap()
        textField.typeText("Drink water")
        
        // WHEN
        let saveButton = app.buttons["Save"]
        XCTAssertTrue(saveButton.exists)
        saveButton.tap()
        
        // THEN
        let habitCell = app.tables.cells.staticTexts["Drink water"]
        XCTAssertTrue(habitCell.waitForExistence(timeout: 2))
    }
    
    func testCancelButton_DismissesAddHabitScreen() throws {
        // GIVEN
        app.navigationBars["My Habits"].buttons["Add"].tap()
        
        // WHEN
        app.navigationBars.buttons["Cancel"].tap()
        
        // THEN
        let mainScreenTitle = app.navigationBars["My Habits"]
        XCTAssertTrue(mainScreenTitle.waitForExistence(timeout: 1))
    }
    
    func testEmptyHabitTitle_DoesNotSave() throws {
        // GIVEN
        app.navigationBars["My Habits"].buttons["Add"].tap()
        
        // WHEN
        app.buttons["Save"].tap()
        
        // THEN
        let cancelButton = app.navigationBars.buttons["Cancel"]
        XCTAssertTrue(cancelButton.exists)
    }
    
    func testMultipleHabits_DisplayedInList() throws {
        // GIVEN
        let habits = ["Habit 1", "Habit 2", "Habit 3"]
        
        // WHEN
        for habitTitle in habits {
            app.navigationBars["My Habits"].buttons["Add"].tap()
            app.textFields["Title"].tap()
            app.textFields["Title"].typeText(habitTitle)
            app.buttons["Save"].tap()
        }
        
        // THEN
        for habitTitle in habits {
            let cell = app.tables.cells.staticTexts[habitTitle]
            XCTAssertTrue(cell.exists, "Habit '\(habitTitle)' should be displayed")
        }
    }
    
    #if DEBUG
    func testDebugCrashButton_ExistsInDebug() throws {
        // GIVEN
        // WHEN
        let crashButton = app.buttons["Test Crash"]
        XCTAssertTrue(crashButton.exists, "Test Crash button should exist in DEBUG build")
    }
    #endif
    
    @MainActor
    func testExample() throws {
        // UI tests must launch the application that they test.
        let app = XCUIApplication()
        app.launch()

        // Use XCTAssert and related functions to verify your tests produce the correct results.
    }

    @MainActor
    func testLaunchPerformance() throws {
        if #available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 7.0, *) {
            // This measures how long it takes to launch your application.
            measure(metrics: [XCTApplicationLaunchMetric()]) {
                XCUIApplication().launch()
            }
        }
    }
}
