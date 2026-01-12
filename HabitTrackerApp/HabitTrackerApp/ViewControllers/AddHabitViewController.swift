//
//  AddHabitViewController.swift
//  HabitTrackerApp
//
//  Created by дилара  on 11.01.2026.
//

import UIKit
import HabitAPI
import FirebaseAnalytics

class AddHabitViewController: UIViewController {

    // MARK: Dependencies
    private let habitRepository: HabitRepository
    private let remoteConfigService: RemoteConfigService
    
    // MARK: UI Elements
    private var stackView: UIStackView!

    // MARK: init
    init(
        habitRepository: HabitRepository,
        remoteConfigService: RemoteConfigService
    ) {
        self.habitRepository = habitRepository
        self.remoteConfigService = remoteConfigService
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: Life Cycle
    
    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        setupNavigationBar()
        loadBDUIConfig()
    }
    

    // MARK: Private functions
    
    private func setupUI() {
        view.backgroundColor = .systemBackground 
        setupStackView()
    }
    
    private func setupStackView() {
        stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }
    
    private func setupNavigationBar() {
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .cancel,
            target: self,
            action: #selector(cancelTapped)
        )
    }
    
    @objc private func cancelTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    private func loadBDUIConfig(){
        Task {
            await remoteConfigService.fetchAndActivate()
            if let config = await remoteConfigService.getAddHabitConfig() {
                await MainActor.run {
                    render(config: config)
                }
            }
        }
    }
    
    private func render(config: ScreenConfig) {
        
        stackView.arrangedSubviews.forEach{ $0.removeFromSuperview() }
        
        title = config.title
        
        for component in config.components {
            switch component.type{
            case "label":
                if let text = component.text{
                    let label = UILabel()
                    label.text = text
                    label.font = .systemFont(ofSize: 16)
                    
                    if let style = component.style, let colorString = style.color {
                        label.textColor = colorFromString(colorString)
                    }
                    stackView.addArrangedSubview(label)
                }
                
            case "input":
                let textField = UITextField()
                textField.placeholder = component.placeholder
                textField.borderStyle = .roundedRect
                textField.tag = 100
                stackView.addArrangedSubview(textField)

            case "button":
                if let title = component.title {
                    let button = UIButton(type: .system)
                    button.setTitle(title, for: .normal)
                    button.setTitleColor(.white, for: .normal)
                    button.backgroundColor = .systemBlue
                    button.layer.cornerRadius = 8
                    button.heightAnchor.constraint(equalToConstant: 44).isActive = true
                    
                    if let buttonStyle = component.style, let bgColor = buttonStyle.backgroundColor {
                        button.backgroundColor = colorFromString(bgColor)
                    } else {
                        button.backgroundColor = .systemBlue
                    }
                    
                    if component.action == "save" {
                        button.addTarget(self, action: #selector(saveHabit(_:)), for: .touchUpInside)
                    }
                    
                    stackView.addArrangedSubview(button)
                }
                
            default:
                break
            }
        }
        
        #if DEBUG
        print("BDUI Config rendered: \(config)")
        #endif
        
    }
    
    private func colorFromString(_ colorString: String) -> UIColor {
        switch colorString.lowercased() {
        case "pink":
            return .systemPink
        case "blue":
            return .systemBlue
        case "grey", "gray":
            return .systemGray
        case "green":
            return .systemGreen
        case "purple":
            return .systemPurple
        case "yellow":
            return .systemYellow
        case "orange":
            return .systemOrange
        case "red":
            return .systemRed
        default:
            return .label
        }
    }
    
    @objc private func saveHabit(_ sender: UIButton) {
        
        let inputField = stackView.arrangedSubviews.first {$0.tag == 100} as? UITextField
        guard let title = inputField?.text, !title.isEmpty else { return }
        
        let habit = Habit(title: title)
        habitRepository.save(habit)
        
        Analytics.logEvent("habit_added", parameters: ["title": title])
        
        navigationController?.popViewController(animated: true)
        
    }

}
