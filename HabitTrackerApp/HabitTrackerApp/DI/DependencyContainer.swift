//
//  DependencyContainer.swift
//  HabitTrackerApp
//
//  Created by дилара  on 10.01.2026.
//

import Foundation
import HabitAPI
import HabitImpl

final class DependencyContainer {
    
    // MARK: - Dependencies
    lazy var habitRepository: HabitRepository = {
        return InMemoryHabitRepository()
    }()
    
    lazy var remoteConfigService: RemoteConfigService = {
        return RemoteConfigService()
    }()
    
    // MARK: - Factory Methods
    func makeHbaitListViewController() -> HabitListViewController {
        return HabitListViewController(
            habitRepository: habitRepository,
            remoteConfigService: remoteConfigService
        )
    }
    
    func makeAddHabitListViewController() -> AddHabitViewController {
        return AddHabitViewController(
            habitRepository: habitRepository,
            remoteConfigService: remoteConfigService
        )
    }
}


