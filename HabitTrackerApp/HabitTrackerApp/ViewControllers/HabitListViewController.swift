//
//  HabitListViewController.swift
//  HabitTrackerApp
//
//  Created by дилара  on 09.01.2026.
//

import UIKit
import HabitAPI
import FirebaseAnalytics
import FirebaseCrashlytics

class HabitListViewController: UIViewController {
    
    // MARK: Dependencies
    private let habitRepository: HabitRepository
    private let remoteConfigService: RemoteConfigService
    
    private let dependencyContainer: DependencyContainer?
    
    // MARK: UI Elements
    private var habits: [Habit] = []
    private var tableView: UITableView!
    private var addButton: UIBarButtonItem!
    
    // MARK: init
    init(
        habitRepository: HabitRepository,
        remoteConfigService: RemoteConfigService,
        dependencyContainer: DependencyContainer? = nil
    ) {
        self.habitRepository = habitRepository
        self.remoteConfigService = remoteConfigService
        self.dependencyContainer = dependencyContainer
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        printBuildConfig()
        setupUI()
        setupNavigationBar()
        loadHabits()
        
#if DEBUG
        let button = UIButton(type: .roundedRect)
        button.frame = CGRect(x: 100, y: 100, width: 200, height: 30)
        button.setTitle("Test Crash", for: [])
        button.titleLabel?.font = .boldSystemFont(ofSize: 40)
        button.addTarget(self, action: #selector(self.crashButtonTapped(_:)), for: .touchUpInside)
        view.addSubview(button)
#endif
    }
    
    @objc func crashButtonTapped(_ sender: AnyObject) {
        let numbers = [0]
        let _ = numbers[1]
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadHabits()
    }
    
    
    // MARK: Private functions
    private func setupUI() {
        view.backgroundColor = .systemBackground
        setupTableView()
    }
    
    private func setupTableView() {
        tableView = UITableView(frame: .zero, style: .plain)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "HabitCell")
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
    
    private func setupNavigationBar() {
        title = "My Habits"
        addButton = UIBarButtonItem (
            barButtonSystemItem: .add,
            target: self,
            action: #selector(addButtonTapped)
        )
        
        navigationItem.rightBarButtonItem = addButton
    }
    
    @objc private func addButtonTapped() {
        guard let container = dependencyContainer else {
            let addHabitVC = AddHabitViewController (
                habitRepository: habitRepository,
                remoteConfigService: remoteConfigService
            )
            navigationController?.pushViewController(addHabitVC, animated: true)
            return
        }
        
        let addHabitVC = container.makeAddHabitListViewController()
        navigationController?.pushViewController(addHabitVC, animated: true)
    }
    
    private func loadHabits() {
        habits = habitRepository.getAll()
        tableView.reloadData()
    }
    
    private func printBuildConfig() {
#if DEBUG
        print("Build Configuration: Debug")
#else
        print("Build Configuration: Release")
#endif
    }
    
}

// MARK: UITableViewDataSource
extension HabitListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return habits.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "HabitCell", for: indexPath)
        let habit = habits[indexPath.row]
        cell.textLabel!.text = habit.title
        cell.selectionStyle = .none
        return cell
    }
}


// MARK: UITableViewDelegate
extension HabitListViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
}
