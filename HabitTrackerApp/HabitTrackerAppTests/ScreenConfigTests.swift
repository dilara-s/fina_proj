//
//  ScreenConfigTests.swift
//  HabitTrackerAppTests
//
//  Created by дилара  on 12.01.2026.
//

import Foundation
import XCTest
@testable import HabitTrackerApp

final class ScreenConfigTests: XCTestCase {
    
    func testScreenConfigDecoding() throws {
        // GIVEN
        let json = """
        {
            "title": "My habits",
            "components": [
                {
                    "type": "label",
                    "text": "Add new habit"
                },
                {
                    "type": "input",
                    "placeholder": "Title"
                },
                {
                    "type": "button",
                    "title": "Save",
                    "action": "save"
                }
            ]
        }
        """.data(using: .utf8)!
        
        // WHEN
        let config = try JSONDecoder().decode(ScreenConfig.self, from: json)
        
        // THEN
        XCTAssertEqual(config.title, "My habits")
        XCTAssertEqual(config.components.count, 3)
        XCTAssertEqual(config.components[0].type, "label")
        XCTAssertEqual(config.components[1].type, "input")
        XCTAssertEqual(config.components[2].type, "button")
    }
}
