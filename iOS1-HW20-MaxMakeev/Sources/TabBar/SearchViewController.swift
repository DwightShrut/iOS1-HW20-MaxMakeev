//
//  SearchViewController.swift
//  iOS1-HW20-MaxMakeev
//
//  Created by Макс Макеев on 26.08.2025.
//

import UIKit
import SnapKit

final class SearchViewController: UIViewController {
    
    // MARK: - Outlets
    
    private lazy var searchTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Search..."
        textField.backgroundColor = .systemGray6
        textField.layer.cornerRadius = 15
        return textField
    }()
    
    private lazy var searchButton: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = 15
        button.setTitleColor(.white, for: .normal)
        button.setTitle("Press to Search", for: .normal)
        return button
    }()
    
    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.largeTitleDisplayMode = .always
        title = "Поиск"
        setupHierarchy()
        setupLayout()
    }
    
    // MARK: - Setup
    
    private func setupHierarchy() {
        view.addSubview(searchTextField)
        view.addSubview(searchButton)
    }
    
    private func setupLayout() {
        searchTextField.snp.makeConstraints { make in
            make.centerX.centerY.equalTo(view)
            make.height.equalTo(40)
            make.width.equalTo(300)
        }
        
        searchButton.snp.makeConstraints { make in
            make.top.equalTo(searchTextField.snp.bottom).offset(30)
            make.centerX.equalTo(view)
            make.width.equalTo(170)
        }
    }
}
