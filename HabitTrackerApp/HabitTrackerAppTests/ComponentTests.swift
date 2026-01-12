//
//  ComponentTests.swift
//  HabitTrackerAppTests
//
//  Created by дилара  on 10.01.2026.
//

import XCTest
@testable import HabitTrackerApp
import FirebaseRemoteConfig

final class ComponentTests: XCTestCase {
    
    func testComponentDecoding_Label() throws {
        // GIVEN
        let json = """
        {
            "type": "label",
            "text": "Test label",
            "style": {
                "color": "blue"
            }
        }
        """.data(using: .utf8)!
        
        // WHEN
        let component = try JSONDecoder().decode(Component.self, from: json)
        
        // THEN
        XCTAssertEqual(component.type, "label")
        XCTAssertEqual(component.text, "Test label")
        XCTAssertEqual(component.style?.color, "blue")
        XCTAssertNil(component.placeholder)
        XCTAssertNil(component.action)
    }
    
    func testComponentDecoding_Input() throws {
        // GIVEN
        let json = """
        {
            "type": "input",
            "placeholder": "Enter title"
        }
        """.data(using: .utf8)!
        
        // WHEN
        let component = try JSONDecoder().decode(Component.self, from: json)
        
        // THEN
        XCTAssertEqual(component.type, "input")
        XCTAssertEqual(component.placeholder, "Enter title")
        XCTAssertNil(component.text)
    }
    
    func testComponentDecoding_Button() throws {
        // GIVEN
        let json = """
        {
            "type": "button",
            "title": "Save",
            "action": "save",
            "style": {
                "backgroundColor": "pink"
            }
        }
        """.data(using: .utf8)!
        
        // WHEN
        let component = try JSONDecoder().decode(Component.self, from: json)
        
        // THEN
        XCTAssertEqual(component.type, "button")
        XCTAssertEqual(component.title, "Save")
        XCTAssertEqual(component.action, "save")
        XCTAssertEqual(component.style?.backgroundColor, "pink")
        XCTAssertNil(component.placeholder)
    }
    
}
