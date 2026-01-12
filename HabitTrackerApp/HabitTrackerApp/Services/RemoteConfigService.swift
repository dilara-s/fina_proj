//
//  RemoteConfigService.swift
//  HabitTrackerApp
//
//  Created by дилара  on 09.01.2026.
//

import Foundation
import FirebaseRemoteConfig

public actor RemoteConfigService {
    
    private let remoteConfig = RemoteConfig.remoteConfig()
    
    init() {
        setupRemoteConfig()
        setDefaultValues()
    }
    
    func fetchAndActivate() async {
        do {
            try await remoteConfig.fetchAndActivate()
        } catch {
            print("Failed to fetch remote config \(error)")
        }
    }
    
    func getAddHabitConfig() async -> ScreenConfig? {
        let jsonString = remoteConfig.configValue(forKey: "add_habit_config").stringValue
        return parseScreenConfig(jsonString: jsonString)
    }
    
    private func parseScreenConfig(jsonString: String) -> ScreenConfig? {
        guard let jsonData = jsonString.data(using: .utf8) else {
            return nil
        }
        
        do {
            return try JSONDecoder().decode(ScreenConfig.self, from: jsonData)
        } catch {
            return nil
        }
    }
    
    private func setupRemoteConfig() {
        #if DEBUG
        let fetchInterval: TimeInterval = 0
        
        #else
        let fetchInterval: TimeInterval = 3600
        
        #endif
        remoteConfig.configSettings.minimumFetchInterval = fetchInterval
    }
    
    private func setDefaultValues() {
        
        let defaultConfig: String = """
        {
          "title": "My habits",
          "components": [
            {
              "type": "label",
              "text": "Add new habit",
              "style": {
                "color": "blue"
              }
            },
            {
              "type": "input",
              "placeholder": "Title"
            },
            {
              "type": "button",
              "title": "Save",
              "action": "save",
              "style": {
                "backgroundColor": "green"
              }
            }
          ]
        }
        """
        
        let defauls: [String: NSObject] = [
            "add_habit_config": defaultConfig as NSObject
        ]
        
        remoteConfig.setDefaults(defauls)
    }
    
    
}
