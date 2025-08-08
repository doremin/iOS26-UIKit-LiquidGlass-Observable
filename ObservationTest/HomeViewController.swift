//
//  HomeViewController.swift
//  ObservationTest
//
//  Created by doremin on 8/8/25.
//

import UIKit
import Observation

import SubviewHierarchy

final class Debouncer {
    private var workItem: DispatchWorkItem?
    
    func schedule(after seconds: Double, _ action: @escaping @MainActor () -> Void) {
        workItem?.cancel()
        workItem = DispatchWorkItem(block: action)
        guard let workItem else { return }
        DispatchQueue.main.asyncAfter(deadline: .now() + seconds, execute: workItem)
    }
}

@Observable
final class HomeViewModel {
    var count = 0
    var query = ""
    
    func increment() {
        count += 1
    }
    
    func decrement() {
        count -= 1
    }
}

final class HomeViewController: UIViewController {
    
    let viewModel = HomeViewModel()

    private let label: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        label.textAlignment = .center
        return label
    }()

    private let incrementButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Increment", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        return button
    }()

    private let decrementButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Decrement", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        return button
    }()
    
    private let textField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Search..."
        return textField
    }()
    
    private let queryLabel: UILabel = {
        let label = UILabel()
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let debouncer = Debouncer()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        view {
            label
            decrementButton
            incrementButton
            textField
            queryLabel
        }

        incrementButton.addTarget(self, action: #selector(incrementTapped), for: .touchUpInside)
        decrementButton.addTarget(self, action: #selector(decrementTapped), for: .touchUpInside)
        textField.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
        

        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -40),

            incrementButton.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 32),
            incrementButton.leadingAnchor.constraint(equalTo: view.centerXAnchor, constant: 16),
            incrementButton.heightAnchor.constraint(equalToConstant: 50),

            decrementButton.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 32),
            decrementButton.trailingAnchor.constraint(equalTo: view.centerXAnchor, constant: -16),
            decrementButton.heightAnchor.constraint(equalToConstant: 50),
            
            textField.topAnchor.constraint(equalTo: decrementButton.bottomAnchor, constant: 32),
            textField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textField.widthAnchor.constraint(equalToConstant: 150),
            textField.heightAnchor.constraint(equalToConstant: 40),
            
            queryLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            queryLabel.topAnchor.constraint(equalTo: textField.bottomAnchor, constant: 100)
        ])
    }
    
    @objc private func textFieldDidChange(_ textField: UITextField) {
        viewModel.query = textField.text ?? ""
    }
    
    override func updateProperties() {
        super.updateProperties()
        
        label.text = "\(viewModel.count)"
        _ = viewModel.query
        debouncer.schedule(after: 1) { [weak self] in
            guard let self else { return }
            queryLabel.text = viewModel.query
        }
    }

    @objc private func incrementTapped() {
        viewModel.increment()
    }

    @objc private func decrementTapped() {
        viewModel.decrement()
    }
}
